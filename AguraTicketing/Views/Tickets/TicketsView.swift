//
//  TicketsView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct TicketsView: View {
    @StateObject private var viewModel = TicketsViewModel()
    
    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if viewModel.tickets.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "ticket")
                            .font(.system(size: 50))
                            .foregroundColor(.secondary)
                        Text("No tickets yet")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Text("Purchase tickets to see them here")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List(viewModel.tickets) { ticket in
                        NavigationLink(destination: TicketDetailView(ticket: ticket)) {
                            TicketRow(ticket: ticket)
                        }
                    }
                    .listStyle(PlainListStyle())
                }
            }
            .navigationTitle("My Tickets")
            .onAppear {
                viewModel.fetchTickets()
            }
        }
    }
}

struct TicketRow: View {
    let ticket: Ticket
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(ticket.event.title)
                        .font(.headline)
                        .lineLimit(2)
                    
                    Text(ticket.event.venue.name)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text("RWF \(Int(ticket.totalPrice))")
                        .font(.headline)
                    Text(ticket.status.capitalized)
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(statusColor(for: ticket.status).opacity(0.2))
                        .foregroundColor(statusColor(for: ticket.status))
                        .cornerRadius(4)
                }
            }
            
            Divider()
            
            HStack {
                Label(ticket.event.formattedStartDate, systemImage: "calendar")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Label("\(ticket.quantity) ticket(s)", systemImage: "ticket")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 8)
    }
    
    private func statusColor(for status: String) -> Color {
        switch status.lowercased() {
        case "confirmed", "active":
            return .green
        case "pending":
            return .orange
        case "cancelled":
            return .red
        default:
            return .secondary
        }
    }
}

