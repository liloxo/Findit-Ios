//
//  BrowseView.swift
//  Findit-Ios
//
//  Browse screen - shows all listings
//

import SwiftUI

struct BrowseView: View {
    @ObservedObject private var viewModel = BrowseViewModel.shared
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Search bar
                SearchBar(text: $viewModel.state.searchQuery)
                    .onChange(of: viewModel.state.searchQuery) { _, newValue in
                        viewModel.searchListings(query: newValue)
                    }
                    .padding(.horizontal, AppSpacing.medium)
                    .padding(.top, AppSpacing.extraSmall)
                
                // Filters
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: AppSpacing.small) {
                        // All filter
                        FilterChip(
                            title: "All",
                            isSelected: viewModel.state.selectedType == nil && viewModel.state.selectedCategory == nil
                        ) {
                            viewModel.clearFilters()
                        }
                        
                        // Type filters
                        ForEach(ListingType.allCases, id: \.self) { type in
                            FilterChip(
                                title: type.displayName,
                                icon: type.icon,
                                isSelected: viewModel.state.selectedType == type
                            ) {
                                viewModel.filterByType(type)
                            }
                        }
                        
                        Divider()
                            .frame(height: 24)
                        
                        // Category filters
                        ForEach(Category.allCases, id: \.self) { category in
                            FilterChip(
                                title: category.displayName,
                                icon: category.icon,
                                isSelected: viewModel.state.selectedCategory == category
                            ) {
                                viewModel.filterByCategory(category)
                            }
                        }
                    }
                    .padding(.horizontal, AppSpacing.medium)
                    .padding(.vertical, AppSpacing.small)
                }
                
                // Results count (when filtering)
                if !viewModel.state.searchQuery.isEmpty || 
                   viewModel.state.selectedType != nil || 
                   viewModel.state.selectedCategory != nil {
                    HStack {
                        Text("\(viewModel.state.filteredListings.count) result\(viewModel.state.filteredListings.count == 1 ? "" : "s")")
                            .bodySmall()
                            .foregroundColor(AppColors.onSurfaceVariant)
                        Spacer()
                    }
                    .padding(.horizontal, AppSpacing.medium)
                    .padding(.vertical, AppSpacing.small)
                }
                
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
                } else if viewModel.state.filteredListings.isEmpty {
                    EmptyState(
                        icon: "magnifyingglass",
                        title: "No Listings Found",
                        message: "Try adjusting your search or filters to find what you're looking for."
                    )
                } else {
                    ScrollView {
                        LazyVStack(spacing: AppSpacing.medium) {
                            ForEach(viewModel.state.filteredListings) { listing in
                                NavigationLink(value: listing) {
                                    ListingCard(listing: listing)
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
            .navigationTitle("FindIt")
            .navigationBarTitleDisplayMode(.large)
            .navigationDestination(for: Listing.self) { listing in
                ListingDetailsView(listing: listing)
            }
            .task {
                // Only load if not already loaded
                if viewModel.state.listings.isEmpty && !viewModel.state.isLoading {
                    await viewModel.loadListings()
                }
            }
        }
    }
}

#Preview {
    BrowseView()
}
