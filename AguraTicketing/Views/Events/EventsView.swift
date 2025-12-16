//
//  EventsView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct EventsView: View {
    @StateObject private var viewModel = EventsViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                VStack(spacing: 0) {
                    // Search bar
                    HStack(spacing: Theme.Spacing.sm) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(Theme.textSecondary)
                            .font(.system(size: 18))
                        
                        TextField("Search events, venues...", text: $viewModel.searchText)
                            .font(Theme.Typography.body)
                    }
                    .padding(Theme.Spacing.md)
                    .background(Theme.cardBackground)
                    .cornerRadius(Theme.CornerRadius.large)
                    .shadow(color: Theme.cardShadow, radius: 4, x: 0, y: 2)
                    .padding(Theme.Spacing.md)
                    
                    // Events list
                    if viewModel.isLoading {
                        ProgressView()
                            .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else if viewModel.filteredEvents.isEmpty {
                        VStack(spacing: Theme.Spacing.lg) {
                            ZStack {
                                Circle()
                                    .fill(Theme.primaryColor.opacity(0.1))
                                    .frame(width: 120, height: 120)
                                
                                Image(systemName: "calendar.badge.exclamationmark")
                                    .font(.system(size: 50))
                                    .foregroundColor(Theme.primaryColor)
                            }
                            
                            Text("No events found")
                                .font(Theme.Typography.title2)
                                .foregroundColor(Theme.textPrimary)
                            
                            Text("Try adjusting your search")
                                .font(Theme.Typography.subheadline)
                                .foregroundColor(Theme.textSecondary)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(Theme.Spacing.xl)
                    } else {
                        ScrollView {
                            LazyVStack(spacing: Theme.Spacing.md) {
                                ForEach(viewModel.filteredEvents) { event in
                                    NavigationLink(destination: EventDetailView(eventId: event.id)) {
                                        EventCardView(event: event, onTap: {})
                                    }
                                }
                            }
                            .padding(Theme.Spacing.md)
                        }
                    }
                }
            }
            .navigationTitle("Events")
            .navigationBarTitleDisplayMode(.large)
            .onAppear {
                viewModel.fetchEvents()
            }
        }
    }
}


