//
//  ListingDetailsView.swift
//  Findit-Ios
//
//  Listing details screen
//

import SwiftUI

struct ListingDetailsView: View {
    let listing: Listing
    @State private var navigateToEdit = false
    
    private var isOwnListing: Bool {
        listing.userId == AuthService.shared.currentUserId
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.large) {
                // Header Section - Type and Status
                HStack {
                    // Type Badge
                    HStack(spacing: AppSpacing.extraSmall) {
                        Image(systemName: listing.listingType.icon)
                            .font(.system(size: AppSpacing.iconMedium))
                        Text(listing.listingType.displayName)
                            .titleMedium()
                    }
                    .foregroundColor(listing.listingType.color)
                    .padding(AppSpacing.medium)
                    .background(listing.listingType.color.opacity(0.1))
                    .cornerRadiusM()
                    
                    Spacer()
                    
                    // Status Badge
                    HStack(spacing: AppSpacing.extraSmall) {
                        Image(systemName: listing.listingStatus.icon)
                            .font(.system(size: AppSpacing.iconSmall))
                        Text(listing.listingStatus.displayName)
                            .labelMedium()
                    }
                    .foregroundColor(listing.listingStatus.color)
                    .padding(.horizontal, AppSpacing.medium)
                    .padding(.vertical, AppSpacing.small)
                    .background(listing.listingStatus.color.opacity(0.1))
                    .cornerRadiusS()
                }
                
                // Title
                Text(listing.title)
                    .font(AppTypography.headlineLarge)
                    .foregroundColor(AppColors.onSurface)
                
                // Category and Date
                HStack(spacing: AppSpacing.medium) {
                    // Category
                    HStack(spacing: AppSpacing.extraSmall) {
                        Image(systemName: listing.listingCategory.icon)
                            .font(.system(size: AppSpacing.iconMedium))
                            .foregroundColor(listing.listingCategory.color)
                        Text(listing.listingCategory.displayName)
                            .bodyMedium()
                            .foregroundColor(AppColors.onSurfaceVariant)
                    }
                    
                    Spacer()
                    
                    // Date
                    HStack(spacing: AppSpacing.extraSmall) {
                        Image(systemName: "clock")
                            .font(.system(size: AppSpacing.iconSmall))
                        Text(listing.formattedDate)
                            .bodySmall()
                    }
                    .foregroundColor(AppColors.onSurfaceVariant)
                }
                
                Divider()
                
                // Description Section
                VStack(alignment: .leading, spacing: AppSpacing.small) {
                    Text("Description")
                        .titleMedium()
                        .foregroundColor(AppColors.onSurface)
                    
                    Text(listing.description)
                        .bodyLarge()
                        .foregroundColor(AppColors.onSurfaceVariant)
                }
                
                Divider()
                
                // Location Section
                VStack(alignment: .leading, spacing: AppSpacing.small) {
                    Text("Location")
                        .titleMedium()
                        .foregroundColor(AppColors.onSurface)
                    
                    HStack(spacing: AppSpacing.small) {
                        Image(systemName: "location.fill")
                            .font(.system(size: AppSpacing.iconMedium))
                            .foregroundColor(AppColors.primary)
                        
                        VStack(alignment: .leading, spacing: AppSpacing.extraSmall) {
                            Text(listing.city)
                                .bodyLarge()
                                .foregroundColor(AppColors.onSurface)
                            
                            if let area = listing.area {
                                Text(area)
                                    .bodyMedium()
                                    .foregroundColor(AppColors.onSurfaceVariant)
                            }
                        }
                    }
                }
                
                Divider()
                
                // Contact Section
                VStack(alignment: .leading, spacing: AppSpacing.small) {
                    Text("Contact Information")
                        .titleMedium()
                        .foregroundColor(AppColors.onSurface)
                    
                    HStack(spacing: AppSpacing.small) {
                        Image(systemName: "phone.fill")
                            .font(.system(size: AppSpacing.iconMedium))
                            .foregroundColor(AppColors.primary)
                        
                        Text(listing.contact)
                            .bodyLarge()
                            .foregroundColor(AppColors.onSurface)
                    }
                }
                
                // Tags Section (if any)
                if !listing.tags.isEmpty {
                    Divider()
                    
                    VStack(alignment: .leading, spacing: AppSpacing.small) {
                        Text("Tags")
                            .titleMedium()
                            .foregroundColor(AppColors.onSurface)
                        
                        FlowLayout(spacing: AppSpacing.small) {
                            ForEach(listing.tags, id: \.self) { tag in
                                Text(tag)
                                    .labelSmall()
                                    .foregroundColor(AppColors.primary)
                                    .padding(.horizontal, AppSpacing.small)
                                    .padding(.vertical, AppSpacing.extraSmall)
                                    .background(AppColors.primaryContainer)
                                    .cornerRadiusS()
                            }
                        }
                    }
                }
            }
            .padding(AppSpacing.medium)
        }
        .background(AppColors.background)
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            if isOwnListing {
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(value: listing.id ?? "") {
                        HStack(spacing: AppSpacing.extraSmall) {
                            Image(systemName: "pencil")
                            Text("Edit")
                        }
                        .foregroundColor(AppColors.primary)
                    }
                }
            }
        }
        .navigationDestination(for: String.self) { _ in
            EditListingView(listing: listing)
        }
    }
}

#Preview {
    NavigationStack {
        ListingDetailsView(listing: Listing.sample1)
    }
}

