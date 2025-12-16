//
//  EventDetailView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//  View displaying detailed information about a specific event
//

import SwiftUI
import Combine

/// View for displaying event details with ticket categories and purchase option
struct EventDetailView: View {
    let eventId: String
    
    @State private var eventDetail: EventDetail?
    @State private var isLoading = true
    @State private var errorMessage: String?
    @State private var showTicketPurchase = false
    @State private var cancellables = Set<AnyCancellable>()
    
    private let eventService = EventService.shared
    
    var body: some View {
        ZStack {
            Theme.backgroundColor.ignoresSafeArea()
            
            ScrollView {
                if isLoading {
                    LoadingStateView()
                } else if let eventDetail = eventDetail {
                    VStack(alignment: .leading, spacing: 0) {
                        // Event image header
                        ZStack(alignment: .topTrailing) {
                            if let imageUrl = eventDetail.event.imageUrl, !imageUrl.isEmpty {
                                AsyncImage(url: URL(string: imageUrl)) { image in
                                    image
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                } placeholder: {
                                    Theme.primaryGradient
                                }
                            } else {
                                Theme.primaryGradient
                            }
                            
                            VStack {
                                HStack {
                                    Spacer()
                                    Text(eventDetail.event.category.uppercased())
                                        .font(Theme.Typography.caption)
                                        .fontWeight(.bold)
                                        .foregroundColor(.white)
                                        .padding(.horizontal, Theme.Spacing.sm)
                                        .padding(.vertical, Theme.Spacing.xs)
                                        .background(Theme.accentColor)
                                        .cornerRadius(Theme.CornerRadius.small)
                                        .padding(Theme.Spacing.md)
                                }
                                Spacer()
                            }
                        }
                        .frame(height: 300)
                        .clipped()
                    
                        // Content
                        VStack(alignment: .leading, spacing: Theme.Spacing.lg) {
                            // Title and Info
                            VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                                Text(eventDetail.event.title)
                                    .font(Theme.Typography.largeTitle)
                                    .foregroundColor(Theme.textPrimary)
                                
                                // Date and venue
                                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                                    HStack(spacing: Theme.Spacing.sm) {
                                        Image(systemName: "calendar")
                                            .foregroundColor(Theme.primaryColor)
                                        Text(eventDetail.event.formattedStartDate)
                                            .font(Theme.Typography.subheadline)
                                            .foregroundColor(Theme.textSecondary)
                                    }
                                    
                                    HStack(spacing: Theme.Spacing.sm) {
                                        Image(systemName: "location.fill")
                                            .foregroundColor(Theme.primaryColor)
                                        Text(eventDetail.event.venue.fullAddress)
                                            .font(Theme.Typography.subheadline)
                                            .foregroundColor(Theme.textSecondary)
                                    }
                                }
                            }
                            .padding(Theme.Spacing.lg)
                            
                            // Description
                            if let description = eventDetail.event.description {
                                CardView {
                                    VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                                        Text("About")
                                            .font(Theme.Typography.headline)
                                            .foregroundColor(Theme.textPrimary)
                                        
                                        Text(description)
                                            .font(Theme.Typography.body)
                                            .foregroundColor(Theme.textSecondary)
                                    }
                                }
                                .padding(.horizontal, Theme.Spacing.md)
                            }
                            
                            // Ticket categories
                            if let categories = eventDetail.ticketCategories, !categories.isEmpty {
                                VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                                    Text("Ticket Categories")
                                        .font(Theme.Typography.title3)
                                        .foregroundColor(Theme.textPrimary)
                                        .padding(.horizontal, Theme.Spacing.md)
                                    
                                    ForEach(categories) { category in
                                        TicketCategoryRow(category: category)
                                            .padding(.horizontal, Theme.Spacing.md)
                                    }
                                }
                            }
                            
                            // Buy tickets button
                            if let categories = eventDetail.ticketCategories, !categories.isEmpty {
                                PrimaryButton(
                                    title: "Buy Tickets",
                                    action: { showTicketPurchase = true }
                                )
                                .padding(.horizontal, Theme.Spacing.md)
                                .padding(.bottom, Theme.Spacing.xl)
                            } else {
                                CardView {
                                    Text("Tickets not available yet")
                                        .font(Theme.Typography.subheadline)
                                        .foregroundColor(Theme.textSecondary)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, Theme.Spacing.sm)
                                }
                                .padding(.horizontal, Theme.Spacing.md)
                                .padding(.bottom, Theme.Spacing.xl)
                            }
                        }
                        .background(Theme.backgroundColor)
                    }
                }
            } else if errorMessage != nil {
                EmptyStateView(
                    icon: "exclamationmark.triangle.fill",
                    title: "Unable to load event",
                    message: errorMessage ?? "Please try again later"
                )
            }
        }
        .navigationTitle("Event Details")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            fetchEventDetails()
        }
        .errorAlert(
            errorMessage: $errorMessage,
            onRetry: { fetchEventDetails() }
        )
        .sheet(isPresented: $showTicketPurchase) {
            if let eventDetail = eventDetail {
                TicketPurchaseView(event: eventDetail.event, ticketCategories: eventDetail.ticketCategories ?? [])
            }
        }
    }
    
    /// Fetches event details from the API
    private func fetchEventDetails() {
        eventService.fetchEventDetail(id: eventId)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.errorDescription
                    }
                },
                receiveValue: { [weak self] detail in
                    self?.eventDetail = detail
                }
            )
            .store(in: &cancellables)
    }
}

struct TicketCategoryRow: View {
    let category: TicketCategory
    
    var body: some View {
        CardView {
            HStack {
                VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                    Text(category.name)
                        .font(Theme.Typography.headline)
                        .foregroundColor(Theme.textPrimary)
                    
                    if let description = category.description {
                        Text(description)
                            .font(Theme.Typography.caption)
                            .foregroundColor(Theme.textSecondary)
                    }
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: Theme.Spacing.xs) {
                    Text("RWF \(Int(category.price))")
                        .font(Theme.Typography.title3)
                        .foregroundColor(Theme.primaryColor)
                        .fontWeight(.bold)
                    
                    HStack(spacing: Theme.Spacing.xs) {
                        Image(systemName: "ticket.fill")
                            .font(.system(size: 10))
                        Text("\(category.availableQuantity) available")
                            .font(Theme.Typography.caption)
                    }
                    .foregroundColor(Theme.textSecondary)
                }
            }
        }
    }
}

