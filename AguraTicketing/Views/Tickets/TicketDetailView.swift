//
//  TicketDetailView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI
import CoreImage
import CoreImage.CIFilterBuiltins
import Combine

struct TicketDetailView: View {
    let ticket: Ticket
    @State private var qrCodeImage: UIImage?
    @State private var cancellables = Set<AnyCancellable>()
    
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
                            
                            if let qrCodeImage = qrCodeImage {
                                Image(uiImage: qrCodeImage)
                                    .resizable()
                                    .interpolation(.none)
                                    .scaledToFit()
                                    .frame(width: 250, height: 250)
                                    .padding(Theme.Spacing.md)
                                    .background(Color.white)
                                    .cornerRadius(Theme.CornerRadius.medium)
                                    .shadow(color: Theme.cardShadow, radius: 8, x: 0, y: 4)
                            } else {
                                ProgressView()
                                    .frame(height: 250)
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
                                    HStack {
                                        Image(systemName: "person.fill")
                                            .foregroundColor(Theme.primaryColor)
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
    
    private func fetchQRCode() {
        // Try to fetch QR code from API first
        var localCancellables = Set<AnyCancellable>()
        TicketService.shared.fetchTicketQRCode(id: ticket.id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(_) = completion {
                        // Fallback to generating QR code from ticket ID
                        generateQRCode(from: ticket.id)
                    }
                },
                receiveValue: { [weak self] qrCodeString in
                    self?.generateQRCode(from: qrCodeString)
                }
            )
            .store(in: &localCancellables)
        cancellables = localCancellables
    }
    
    private func generateQRCode(from string: String) {
        // Simple QR code generation using CoreImage
        guard let data = string.data(using: .utf8),
              let filter = CIFilter(name: "CIQRCodeGenerator") else {
            return
        }
        
        filter.setValue(data, forKey: "inputMessage")
        
        if let outputImage = filter.outputImage {
            let transform = CGAffineTransform(scaleX: 10, y: 10)
            let scaledImage = outputImage.transformed(by: transform)
            let context = CIContext()
            if let cgImage = context.createCGImage(scaledImage, from: scaledImage.extent) {
                qrCodeImage = UIImage(cgImage: cgImage)
            }
        }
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

