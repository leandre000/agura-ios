//
//  TicketDetailView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI
import CoreImage
import CoreImage.CIFilterBuiltins

struct TicketDetailView: View {
    let ticket: Ticket
    @State private var qrCodeImage: UIImage?
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // Event info
                VStack(alignment: .leading, spacing: 12) {
                    Text(ticket.event.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Label(ticket.event.venue.fullAddress, systemImage: "location")
                    Label(ticket.event.formattedStartDate, systemImage: "calendar")
                }
                .padding()
                
                Divider()
                
                // Ticket details
                VStack(alignment: .leading, spacing: 12) {
                    Text("Ticket Details")
                        .font(.headline)
                    
                    InfoRow(label: "Ticket Category", value: ticket.ticketCategory.name)
                    InfoRow(label: "Quantity", value: "\(ticket.quantity)")
                    InfoRow(label: "Total Price", value: "RWF \(Int(ticket.totalPrice))")
                    InfoRow(label: "Status", value: ticket.status.capitalized)
                    InfoRow(label: "Purchase Date", value: ticket.formattedPurchaseDate)
                    
                    if let seat = ticket.seat {
                        InfoRow(label: "Seat", value: seat.displayLabel)
                    }
                }
                .padding()
                
                Divider()
                
                // QR Code
                if let qrCodeImage = qrCodeImage {
                    VStack(spacing: 12) {
                        Text("QR Code")
                            .font(.headline)
                        
                        Image(uiImage: qrCodeImage)
                            .resizable()
                            .interpolation(.none)
                            .scaledToFit()
                            .frame(width: 200, height: 200)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .shadow(radius: 4)
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                } else {
                    ProgressView()
                        .frame(maxWidth: .infinity)
                        .padding()
                }
                
                // Ticket names
                if let ticketNames = ticket.ticketNames, !ticketNames.isEmpty {
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Ticket Holders")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        ForEach(ticketNames) { ticketName in
                            HStack {
                                Text(ticketName.name)
                                    .font(.subheadline)
                                Spacer()
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                            .padding(.horizontal)
                        }
                    }
                }
            }
        }
        .navigationTitle("Ticket")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            fetchQRCode()
        }
    }
    
    private func fetchQRCode() {
        // TODO: Implement QR code fetching from API
        // For now, generate a placeholder
        generateQRCode(from: ticket.id)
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
                .foregroundColor(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.medium)
        }
    }
}

