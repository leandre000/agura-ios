//
//  APIService.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  Core networking service handling all API requests with error handling and retry logic
//

import Foundation
import Combine

/// Central API service for making HTTP requests to the backend
/// Handles authentication, error mapping, retry logic, and network monitoring
/// Follows singleton pattern for consistent configuration across the app
class APIService {
    static let shared = APIService()
    
    private let session: URLSession
    private var cancellables = Set<AnyCancellable>()
    private let networkMonitor = NetworkMonitor.shared
    
    /// Initializes the API service with configured URLSession
    /// Sets up timeout, headers, and cache policy
    init() {
        let configuration = URLSessionConfiguration.default
        configuration.timeoutIntervalForRequest = APIConfiguration.timeoutInterval
        configuration.timeoutIntervalForResource = APIConfiguration.timeoutInterval
        configuration.httpAdditionalHeaders = [
            "Accept": "application/json",
            "Content-Type": "application/json",
            "User-Agent": "AGURA-Ticketing-iOS/1.0"
        ]
        configuration.requestCachePolicy = .reloadIgnoringLocalCacheData
        self.session = URLSession(configuration: configuration)
    }
    
    /// Makes an API request with automatic error handling and retry logic
    /// - Parameters:
    ///   - endpoint: API endpoint to call
    ///   - method: HTTP method (GET, POST, PUT, DELETE)
    ///   - body: Encodable request body (optional)
    ///   - headers: Additional HTTP headers (optional)
    ///   - retryCount: Number of retry attempts for network errors (default: 2)
    /// - Returns: Publisher emitting decoded response or APIError
    func request<T: Decodable>(
        endpoint: APIEndpoint,
        method: HTTPMethod = .get,
        body: Encodable? = nil,
        headers: [String: String]? = nil,
        retryCount: Int = 2
    ) -> AnyPublisher<T, APIError> {
        // Check network connectivity
        guard networkMonitor.isConnected else {
            return Fail(error: APIError.noConnection)
                .eraseToAnyPublisher()
        }
        
        guard let url = endpoint.url else {
            return Fail(error: APIError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.cachePolicy = .reloadIgnoringLocalCacheData
        
        // Add authorization header if token exists
        if let token = KeychainService.shared.getAccessToken() {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        
        // Add custom headers
        headers?.forEach { key, value in
            request.setValue(value, forHTTPHeaderField: key)
        }
        
        // Add body if provided
        if let body = body {
            do {
                request.httpBody = try JSONEncoder.default.encode(body)
            } catch {
                return Fail(error: APIError.encodingError(error))
                    .eraseToAnyPublisher()
            }
        }
        
        return session.dataTaskPublisher(for: request)
            .retry(retryCount) { error -> Bool in
                // Only retry on network errors, not on HTTP errors
                if let urlError = error as? URLError {
                    switch urlError.code {
                    case .timedOut, .networkConnectionLost, .notConnectedToInternet:
                        return true // Retry network errors
                    default:
                        return false
                    }
                }
                return false
            }
            .tryMap { data, response -> Data in
                guard let httpResponse = response as? HTTPURLResponse else {
                    throw APIError.invalidResponse
                }
                
                // Log response for debugging
                #if DEBUG
                if let jsonString = String(data: data, encoding: .utf8) {
                    print("API Response (\(httpResponse.statusCode)): \(jsonString.prefix(500))")
                }
                #endif
                
                guard (200...299).contains(httpResponse.statusCode) else {
                    // Handle specific error codes
                    switch httpResponse.statusCode {
                    case 401:
                        // Clear auth on 401 and notify
                        DispatchQueue.main.async {
                            KeychainService.shared.clearAll()
                            NotificationCenter.default.post(name: .userLoggedOut, object: nil)
                        }
                        throw APIError.unauthorized
                    case 403:
                        throw APIError.forbidden
                    case 404:
                        throw APIError.notFound
                    case 500...599:
                        throw APIError.serverError(httpResponse.statusCode)
                    default:
                        throw APIError.httpError(httpResponse.statusCode)
                    }
                }
                
                return data
            }
            .decode(type: T.self, decoder: JSONDecoder.default)
            .catch { error -> AnyPublisher<T, APIError> in
                // Convert URLError to APIError
                if let urlError = error as? URLError {
                    switch urlError.code {
                    case .notConnectedToInternet, .networkConnectionLost:
                        return Fail(error: APIError.noConnection)
                            .eraseToAnyPublisher()
                    case .timedOut:
                        return Fail(error: APIError.timeout)
                            .eraseToAnyPublisher()
                    default:
                        return Fail(error: APIError.networkError(urlError))
                            .eraseToAnyPublisher()
                    }
                }
                
                // Handle APIError
                if let apiError = error as? APIError {
                    return Fail(error: apiError)
                        .eraseToAnyPublisher()
                }
                
                // Handle DecodingError
                if error is DecodingError {
                    return Fail(error: APIError.decodingError(error))
                        .eraseToAnyPublisher()
                }
                
                return Fail(error: APIError.networkError(error))
                    .eraseToAnyPublisher()
            }
            .eraseToAnyPublisher()
    }
}

enum HTTPMethod: String {
    case get = "GET"
    case post = "POST"
    case put = "PUT"
    case delete = "DELETE"
    case patch = "PATCH"
}

enum APIError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case unauthorized
    case forbidden
    case notFound
    case httpError(Int)
    case serverError(Int)
    case networkError(Error)
    case noConnection
    case timeout
    case decodingError(Error)
    case encodingError(Error)
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL. Please check your connection settings."
        case .invalidResponse:
            return "Invalid response from server. Please try again."
        case .unauthorized:
            return "Your session has expired. Please login again."
        case .forbidden:
            return "You don't have permission to perform this action."
        case .notFound:
            return "The requested resource was not found."
        case .httpError(let code):
            return "Server error (Code: \(code)). Please try again later."
        case .serverError(let code):
            return "Server error (Code: \(code)). Our team has been notified."
        case .networkError(let error):
            let nsError = error as NSError
            if nsError.domain == NSURLErrorDomain {
                switch nsError.code {
                case NSURLErrorNotConnectedToInternet:
                    return "No internet connection. Please check your network."
                case NSURLErrorTimedOut:
                    return "Request timed out. Please try again."
                default:
                    return "Network error: \(error.localizedDescription)"
                }
            }
            return "Network error: \(error.localizedDescription)"
        case .noConnection:
            return "No internet connection. Please check your network settings and try again."
        case .timeout:
            return "Request timed out. Please check your connection and try again."
        case .decodingError(let error):
            #if DEBUG
            return "Failed to decode response: \(error.localizedDescription)"
            #else
            return "Unable to process server response. Please try again."
            #endif
        case .encodingError(let error):
            #if DEBUG
            return "Failed to encode request: \(error.localizedDescription)"
            #else
            return "Unable to process your request. Please try again."
            #endif
        case .unknown:
            return "An unexpected error occurred. Please try again."
        }
    }
    
    var recoverySuggestion: String? {
        switch self {
        case .noConnection, .timeout:
            return "Check your internet connection and try again."
        case .unauthorized:
            return "Please login again to continue."
        case .serverError:
            return "The server is experiencing issues. Please try again in a few moments."
        default:
            return "Please try again. If the problem persists, contact support."
        }
    }
}

