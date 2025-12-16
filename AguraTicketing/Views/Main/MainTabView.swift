//
//  MainTabView.swift
//  AguraTicketing
//
//  Created on 01/01/2025.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: selectedTab == 0 ? "house.fill" : "house")
                }
                .tag(0)
            
            EventsView()
                .tabItem {
                    Label("Events", systemImage: selectedTab == 1 ? "calendar" : "calendar")
                }
                .tag(1)
            
            TicketsView()
                .tabItem {
                    Label("Tickets", systemImage: selectedTab == 2 ? "ticket.fill" : "ticket")
                }
                .tag(2)
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: selectedTab == 3 ? "person.fill" : "person")
                }
                .tag(3)
        }
        .accentColor(Theme.primaryColor)
    }
}

