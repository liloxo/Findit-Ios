//
//  MainTabView.swift
//  Findit-Ios
//
//  Main bottom navigation container
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab: TabItem = .browse
    
    var body: some View {
        TabView(selection: $selectedTab) {
            // Browse Tab
            BrowseView()
                .tabItem {
                    Label(TabItem.browse.title, systemImage: selectedTab == .browse ? TabItem.browse.selectedIcon : TabItem.browse.icon)
                }
                .tag(TabItem.browse)
            
            // Add Listing Tab
            AddListingView()
                .tabItem {
                    Label(TabItem.addListing.title, systemImage: selectedTab == .addListing ? TabItem.addListing.selectedIcon : TabItem.addListing.icon)
                }
                .tag(TabItem.addListing)
            
            // Profile Tab
            ProfileView()
                .tabItem {
                    Label(TabItem.profile.title, systemImage: selectedTab == .profile ? TabItem.profile.selectedIcon : TabItem.profile.icon)
                }
                .tag(TabItem.profile)
        }
        .tint(AppColors.primary)
    }
}

#Preview {
    MainTabView()
}

