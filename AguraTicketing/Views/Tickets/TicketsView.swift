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
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                Group {
                    if viewModel.isLoading {
                        LoadingStateView()
                    } else if viewModel.tickets.isEmpty {
                        EmptyStateView(
                            icon: "ticket",
                            title: "No tickets yet",
                            message: "Purchase tickets to see them here"
                        )
                    } else {
                        ScrollView {
                            LazyVStack(spacing: Theme.Spacing.md) {
                                ForEach(viewModel.tickets) { ticket in
                                    NavigationLink(destination: TicketDetailView(ticket: ticket)) {
                                        TicketRow(ticket: ticket)
                                    }
                                }
                            }
                            .padding(Theme.Spacing.md)
                        }
                    }
                }
            }
            .navigationTitle("My Tickets")
            .navigationBarTitleDisplayMode(.large)
            .onAppear {
                viewModel.fetchTickets()
            }
            .errorAlert(
                errorMessage: $viewModel.errorMessage,
                onRetry: { viewModel.fetchTickets() }
            )
        }
    }
}

struct TicketRow: View {
    let ticket: Ticket
    
    var body: some View {
        CardView {
            VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                        Text(ticket.event.title)
                            .font(Theme.Typography.headline)
                            .foregroundColor(Theme.textPrimary)
                            .lineLimit(2)
                        
                        HStack(spacing: Theme.Spacing.xs) {
                            Image(systemName: "location.fill")
                                .font(.system(size: 12))
                                .foregroundColor(Theme.textSecondary)
                            Text(ticket.event.venue.name)
                                .font(Theme.Typography.subheadline)
                                .foregroundColor(Theme.textSecondary)
                                .lineLimit(1)
                        }
                    }
                    
                    Spacer()
                    
                    VStack(alignment: .trailing, spacing: Theme.Spacing.xs) {
                        Text("RWF \(Int(ticket.totalPrice))")
                            .font(Theme.Typography.title3)
                            .foregroundColor(Theme.primaryColor)
                            .fontWeight(.bold)
                        
                        Text(ticket.status.capitalized)
                            .font(Theme.Typography.caption)
                            .fontWeight(.semibold)
                            .padding(.horizontal, Theme.Spacing.sm)
                            .padding(.vertical, Theme.Spacing.xs)
                            .background(statusColor(for: ticket.status).opacity(0.2))
                            .foregroundColor(statusColor(for: ticket.status))
                            .cornerRadius(Theme.CornerRadius.small)
                    }
                }
                
                Divider()
                    .background(Theme.secondaryBackground)
                
                HStack {
                    HStack(spacing: Theme.Spacing.xs) {
                        Image(systemName: "calendar")
                            .font(.system(size: 12))
                            .foregroundColor(Theme.textSecondary)
                        Text(ticket.event.formattedStartDate)
                            .font(Theme.Typography.caption)
                            .foregroundColor(Theme.textSecondary)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: Theme.Spacing.xs) {
                        Image(systemName: "ticket.fill")
                            .font(.system(size: 12))
                            .foregroundColor(Theme.primaryColor)
                        Text("\(ticket.quantity) ticket(s)")
                            .font(Theme.Typography.caption)
                            .foregroundColor(Theme.primaryColor)
                            .fontWeight(.semibold)
                    }
                }
            }
        }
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

