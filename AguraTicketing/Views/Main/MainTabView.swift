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
                    Label("Home", systemImage: "house.fill")
                }
                .tag(0)
            
            EventsView()
                .tabItem {
                    Label("Events", systemImage: "calendar.fill")
                }
                .tag(1)
            
            TicketsView()
                .tabItem {
                    Label("Tickets", systemImage: "ticket.fill")
                }
                .tag(2)
            
            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: "person.fill")
                }
                .tag(3)
        }
        .accentColor(Theme.primaryColor)
    }
}

