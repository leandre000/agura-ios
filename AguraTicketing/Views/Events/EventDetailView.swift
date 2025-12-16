//
//  EventDetailView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI
import Combine

struct EventDetailView: View {
    let eventId: String
    @State private var eventDetail: EventDetail?
    @State private var isLoading = true
    @State private var errorMessage: String?
    @State private var showTicketPurchase = false
    private var cancellables = Set<AnyCancellable>()
    
    private let apiService = APIService.shared
    
    var body: some View {
        ScrollView {
            if isLoading {
                ProgressView()
                    .frame(maxWidth: .infinity)
                    .padding()
            } else if let eventDetail = eventDetail {
                VStack(alignment: .leading, spacing: 20) {
                    // Event image
                    RoundedRectangle(cornerRadius: 0)
                        .fill(Color.blue.opacity(0.2))
                        .frame(height: 250)
                        .overlay(
                            Image(systemName: "photo")
                                .font(.system(size: 60))
                                .foregroundColor(.blue)
                        )
                    
                    VStack(alignment: .leading, spacing: 16) {
                        // Title
                        Text(eventDetail.event.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        // Date and venue
                        VStack(alignment: .leading, spacing: 8) {
                            Label(eventDetail.event.formattedStartDate, systemImage: "calendar")
                            Label(eventDetail.event.venue.fullAddress, systemImage: "location")
                        }
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        
                        // Description
                        if let description = eventDetail.event.description {
                            Text(description)
                                .font(.body)
                        }
                        
                        // Ticket categories
                        if let categories = eventDetail.ticketCategories, !categories.isEmpty {
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Ticket Categories")
                                    .font(.headline)
                                
                                ForEach(categories) { category in
                                    TicketCategoryRow(category: category)
                                }
                            }
                        }
                        
                        // Buy tickets button
                        Button(action: {
                            showTicketPurchase = true
                        }) {
                            Text("Buy Tickets")
                                .fontWeight(.semibold)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                    }
                    .padding()
                }
            } else if let errorMessage = errorMessage {
                VStack(spacing: 16) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.system(size: 50))
                        .foregroundColor(.red)
                    Text(errorMessage)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding()
            }
        }
        .navigationTitle("Event Details")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            fetchEventDetails()
        }
        .sheet(isPresented: $showTicketPurchase) {
            if let eventDetail = eventDetail {
                TicketPurchaseView(event: eventDetail.event, ticketCategories: eventDetail.ticketCategories ?? [])
            }
        }
    }
    
    private func fetchEventDetails() {
        isLoading = true
        errorMessage = nil
        
        apiService.request<EventDetail>(endpoint: .eventMobile(id: eventId))
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { completion in
                    isLoading = false
                    if case .failure(let error) = completion {
                        errorMessage = error.errorDescription
                    }
                },
                receiveValue: { detail in
                    eventDetail = detail
                }
            )
            .store(in: &cancellables)
    }
}

struct TicketCategoryRow: View {
    let category: TicketCategory
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(category.name)
                    .font(.headline)
                if let description = category.description {
                    Text(description)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 4) {
                Text("RWF \(Int(category.price))")
                    .font(.headline)
                Text("\(category.availableQuantity) available")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(8)
    }
}

