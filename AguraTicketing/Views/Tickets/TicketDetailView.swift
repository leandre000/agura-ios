//
//  TicketDetailView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  View displaying ticket details with QR code for entry
//

import SwiftUI
import CoreImage
import CoreImage.CIFilterBuiltins
import Combine

/// View for displaying ticket details including QR code for event entry
struct TicketDetailView: View {
    let ticket: Ticket
    
    @State private var qrCodeImage: UIImage?
    @State private var isLoadingQR = true
    @State private var cancellables = Set<AnyCancellable>()
    
    private let ticketService = TicketService.shared
    
    var body: some View {
        ZStack {
            Theme.backgroundColor.ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: Theme.Spacing.lg) {
                    // Event info card
                    CardView {
                        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                            Text(ticket.event.title)
                                .font(Theme.Typography.title1)
                                .foregroundColor(Theme.textPrimary)
                            
                            HStack(spacing: Theme.Spacing.sm) {
                                Image(systemName: "location.fill")
                                    .foregroundColor(Theme.primaryColor)
                                Text(ticket.event.venue.fullAddress)
                                    .font(Theme.Typography.subheadline)
                                    .foregroundColor(Theme.textSecondary)
                            }
                            
                            HStack(spacing: Theme.Spacing.sm) {
                                Image(systemName: "calendar")
                                    .foregroundColor(Theme.primaryColor)
                                Text(ticket.event.formattedStartDate)
                                    .font(Theme.Typography.subheadline)
                                    .foregroundColor(Theme.primaryColor)
                                    .fontWeight(.semibold)
                            }
                        }
                    }
                    .padding(.horizontal, Theme.Spacing.md)
                    .padding(.top, Theme.Spacing.md)
                    
                    // Ticket details card
                    CardView {
                        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                            Text("Ticket Details")
                                .font(Theme.Typography.headline)
                                .foregroundColor(Theme.textPrimary)
                            
                            Divider()
                                .background(Theme.secondaryBackground)
                            
                            InfoRow(label: "Ticket Category", value: ticket.ticketCategory.name)
                            InfoRow(label: "Quantity", value: "\(ticket.quantity)")
                            InfoRow(label: "Total Price", value: "RWF \(Int(ticket.totalPrice))")
                            InfoRow(label: "Status", value: ticket.status.capitalized)
                            InfoRow(label: "Purchase Date", value: ticket.formattedPurchaseDate)
                            
                            if let seat = ticket.seat {
                                Divider()
                                    .background(Theme.secondaryBackground)
                                InfoRow(label: "Seat", value: seat.displayLabel)
                            }
                        }
                    }
                    .padding(.horizontal, Theme.Spacing.md)
                    
                    // QR Code card
                    CardView {
                        VStack(spacing: Theme.Spacing.md) {
                            Text("QR Code")
                                .font(Theme.Typography.headline)
                                .foregroundColor(Theme.textPrimary)
                            
                            if isLoadingQR {
                                ProgressView()
                                    .frame(width: 250, height: 250)
                            } else if let qrCodeImage = qrCodeImage {
                                Image(uiImage: qrCodeImage)
                                    .resizable()
                                    .interpolation(.none)
                                    .scaledToFit()
                                    .frame(width: 250, height: 250)
                                    .padding(Theme.Spacing.md)
                                    .background(Color.white)
                                    .cornerRadius(Theme.CornerRadius.medium)
                                    .shadow(color: Theme.cardShadow, radius: 8, x: 0, y: 4)
                                    .transition(.scale.combined(with: .opacity))
                            } else {
                                VStack(spacing: Theme.Spacing.sm) {
                                    Image(systemName: "qrcode")
                                        .font(.system(size: 50))
                                        .foregroundColor(Theme.textTertiary)
                                    Text("QR Code unavailable")
                                        .font(Theme.Typography.caption)
                                        .foregroundColor(Theme.textSecondary)
                                }
                                .frame(width: 250, height: 250)
                            }
                            
                            Text("Show this QR code at the venue")
                                .font(Theme.Typography.caption)
                                .foregroundColor(Theme.textSecondary)
                        }
                    }
                    .padding(.horizontal, Theme.Spacing.md)
                    
                    // Ticket names
                    if let ticketNames = ticket.ticketNames, !ticketNames.isEmpty {
                        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                            Text("Ticket Holders")
                                .font(Theme.Typography.headline)
                                .foregroundColor(Theme.textPrimary)
                                .padding(.horizontal, Theme.Spacing.md)
                            
                            ForEach(ticketNames) { ticketName in
                                CardView {
                                    HStack(spacing: Theme.Spacing.md) {
                                        ZStack {
                                            Circle()
                                                .fill(Theme.primaryColor.opacity(0.1))
                                                .frame(width: 40, height: 40)
                                            Image(systemName: "person.fill")
                                                .foregroundColor(Theme.primaryColor)
                                                .font(.system(size: 18))
                                        }
                                        
                                        Text(ticketName.name)
                                            .font(Theme.Typography.body)
                                            .foregroundColor(Theme.textPrimary)
                                        
                                        Spacer()
                                    }
                                }
                                .padding(.horizontal, Theme.Spacing.md)
                            }
                        }
                        .padding(.top, Theme.Spacing.md)
                    }
                }
                .padding(.bottom, Theme.Spacing.xl)
            }
        }
        .navigationTitle("Ticket")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            fetchQRCode()
        }
    }
    
    /// Fetches QR code from API, falls back to local generation if API fails
    private func fetchQRCode() {
        isLoadingQR = true
        ticketService.fetchTicketQRCode(id: ticket.id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    if case .failure(_) = completion {
                        // Fallback to generating QR code from ticket ID
                        self?.generateQRCode(from: self?.ticket.id ?? "")
                    }
                    self?.isLoadingQR = false
                },
                receiveValue: { [weak self] qrCodeString in
                    self?.generateQRCode(from: qrCodeString)
                    self?.isLoadingQR = false
                }
            )
            .store(in: &cancellables)
    }
    
    /// Generates QR code image from a string using CoreImage
    /// - Parameter string: String to encode in QR code
    private func generateQRCode(from string: String) {
        guard let data = string.data(using: .utf8),
              let filter = CIFilter(name: "CIQRCodeGenerator") else {
            isLoadingQR = false
            return
        }
        
        filter.setValue(data, forKey: "inputMessage")
        
        guard let outputImage = filter.outputImage else {
            isLoadingQR = false
            return
        }
        
        let transform = CGAffineTransform(scaleX: 10, y: 10)
        let scaledImage = outputImage.transformed(by: transform)
        let context = CIContext()
        
        if let cgImage = context.createCGImage(scaledImage, from: scaledImage.extent) {
            qrCodeImage = UIImage(cgImage: cgImage)
        }
        isLoadingQR = false
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack {
            Text(label)
                .font(Theme.Typography.subheadline)
                .foregroundColor(Theme.textSecondary)
            Spacer()
            Text(value)
                .font(Theme.Typography.body)
                .foregroundColor(Theme.textPrimary)
                .fontWeight(.semibold)
        }
    }
}

