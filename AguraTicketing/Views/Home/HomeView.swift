//
//  HomeView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = EventsViewModel()
    @EnvironmentObject var authViewModel: AuthenticationViewModel
    @State private var showError = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Theme.backgroundColor.ignoresSafeArea()
                
                ScrollView {
                    VStack(alignment: .leading, spacing: Theme.Spacing.lg) {
                        // Header with Welcome
                        VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                            Text("Welcome back!")
                                .font(Theme.Typography.title2)
                                .foregroundColor(Theme.textPrimary)
                            
                            if let user = authViewModel.currentUser {
                                Text(user.fullName.isEmpty ? "Let's find events" : "Hi, \(user.firstName ?? "User")")
                                    .font(Theme.Typography.title3)
                                    .foregroundColor(Theme.textSecondary)
                            }
                        }
                        .padding(.horizontal, Theme.Spacing.md)
                        .padding(.top, Theme.Spacing.md)
                        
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
                        .padding(.horizontal, Theme.Spacing.md)
                    
                        // Featured events
                        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                            HStack {
                                Text("Featured Events")
                                    .font(Theme.Typography.title2)
                                    .foregroundColor(Theme.textPrimary)
                                
                                Spacer()
                                
                                Button(action: {}) {
                                    Text("See All")
                                        .font(Theme.Typography.subheadline)
                                        .foregroundColor(Theme.primaryColor)
                                }
                            }
                            .padding(.horizontal, Theme.Spacing.md)
                            
                            if viewModel.isLoading {
                                ProgressView()
                                    .frame(maxWidth: .infinity)
                                    .padding(Theme.Spacing.xxl)
                            } else if viewModel.filteredEvents.isEmpty {
                                VStack(spacing: Theme.Spacing.md) {
                                    Image(systemName: "calendar.badge.exclamationmark")
                                        .font(.system(size: 50))
                                        .foregroundColor(Theme.textTertiary)
                                    Text("No events available")
                                        .font(Theme.Typography.subheadline)
                                        .foregroundColor(Theme.textSecondary)
                                }
                                .frame(maxWidth: .infinity)
                                .padding(Theme.Spacing.xxl)
                            } else {
                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: Theme.Spacing.md) {
                                        ForEach(viewModel.filteredEvents.prefix(5)) { event in
                                            NavigationLink(destination: EventDetailView(eventId: event.id)) {
                                                EventCardView(event: event, onTap: {})
                                            }
                                            .frame(width: 320)
                                        }
                                    }
                                    .padding(.horizontal, Theme.Spacing.md)
                                }
                            }
                        }
                        .padding(.top, Theme.Spacing.md)
                        
                        // All events
                        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
                            Text("All Events")
                                .font(Theme.Typography.title2)
                                .foregroundColor(Theme.textPrimary)
                                .padding(.horizontal, Theme.Spacing.md)
                            
                            LazyVStack(spacing: Theme.Spacing.md) {
                                ForEach(viewModel.filteredEvents) { event in
                                    NavigationLink(destination: EventDetailView(eventId: event.id)) {
                                        EventCardView(event: event, onTap: {})
                                    }
                                }
                            }
                            .padding(.horizontal, Theme.Spacing.md)
                            .padding(.bottom, Theme.Spacing.xl)
                        }
                        .padding(.top, Theme.Spacing.lg)
                    }
                }
            }
            .navigationTitle("AGURA")
            .navigationBarTitleDisplayMode(.large)
            .onAppear {
                viewModel.fetchEvents()
            }
            .onChange(of: viewModel.errorMessage) { errorMessage in
                if errorMessage != nil {
                    showError = true
                }
            }
            .alert("Error", isPresented: $showError) {
                Button("OK") {
                    viewModel.errorMessage = nil
                }
                Button("Retry") {
                    viewModel.errorMessage = nil
                    viewModel.fetchEvents()
                }
            } message: {
                if let error = viewModel.errorMessage {
                    Text(error)
                }
            }
        }
    }
}


