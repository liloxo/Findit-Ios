//
//  ProfileView.swift
//  Findit-Ios
//
//  User profile screen
//

import SwiftUI

struct ProfileView: View {
    @ObservedObject private var viewModel = ProfileViewModel.shared
    @State private var selectedSegment = 0
    
    var currentListings: [Listing] {
        switch selectedSegment {
        case 0: return viewModel.state.activeListings
        case 1: return viewModel.state.resolvedListings
        case 2: return viewModel.state.closedListings
        default: return viewModel.state.userListings
        }
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Stats Card
                HStack(spacing: AppSpacing.large) {
                    StatCard(
                        title: "Active",
                        count: viewModel.state.activeListings.count,
                        color: AppColors.success
                    )
                    
                    StatCard(
                        title: "Resolved",
                        count: viewModel.state.resolvedListings.count,
                        color: AppColors.info
                    )
                    
                    StatCard(
                        title: "Closed",
                        count: viewModel.state.closedListings.count,
                        color: AppColors.onSurfaceVariant
                    )
                }
                .padding(AppSpacing.medium)
                
                // Segment Control
                Picker("Status", selection: $selectedSegment) {
                    Text("Active (\(viewModel.state.activeListings.count))").tag(0)
                    Text("Resolved (\(viewModel.state.resolvedListings.count))").tag(1)
                    Text("Closed (\(viewModel.state.closedListings.count))").tag(2)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, AppSpacing.medium)
                .padding(.bottom, AppSpacing.small)
                
                // Content
                if viewModel.state.isLoading {
                    Spacer()
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: AppColors.primary))
                    Spacer()
                } else if let error = viewModel.state.error {
                    EmptyState(
                        icon: "exclamationmark.triangle",
                        title: "Error",
                        message: error
                    )
                } else if currentListings.isEmpty {
                    EmptyState(
                        icon: "tray",
                        title: "No Listings",
                        message: selectedSegment == 0 ? "You haven't posted any active listings yet." : "No \(selectedSegment == 1 ? "resolved" : "closed") listings."
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: AppSpacing.medium) {
                            ForEach(currentListings) { listing in
                                NavigationLink(value: listing) {
                                    ProfileListingCard(
                                        listing: listing,
                                        onDelete: {
                                            Task {
                                                await viewModel.deleteListing(id: listing.id ?? "")
                                            }
                                        },
                                        onStatusChange: { newStatus in
                                            Task {
                                                await viewModel.updateListingStatus(id: listing.id ?? "", newStatus: newStatus)
                                            }
                                        }
                                    )
                                }
                                .buttonStyle(PlainButtonStyle())
                            }
                        }
                        .padding(AppSpacing.medium)
                    }
                    .refreshable {
                        await viewModel.refreshListings()
                    }
                }
            }
            .background(AppColors.background)
            .navigationTitle("My Listings")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: Listing.self) { listing in
                ListingDetailsView(listing: listing)
            }
            .task {
                // Only load if not already loaded
                if viewModel.state.userListings.isEmpty && !viewModel.state.isLoading {
                    await viewModel.loadUserListings()
                }
            }
        }
    }
}

#Preview {
    ProfileView()
}
