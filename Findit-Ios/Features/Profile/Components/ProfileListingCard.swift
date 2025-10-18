//
//  ProfileListingCard.swift
//  Findit-Ios
//
//  Card for user's listings in profile
//

import SwiftUI

struct ProfileListingCard: View {
    let listing: Listing
    let onDelete: () -> Void
    let onStatusChange: (ListingStatus) -> Void
    
    @State private var showingActionSheet = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            // Header
            HStack {
                // Type badge
                HStack(spacing: AppSpacing.extraSmall) {
                    Image(systemName: listing.listingType.icon)
                        .font(.system(size: AppSpacing.iconSmall))
                    Text(listing.listingType.displayName)
                        .labelSmall()
                }
                .foregroundColor(listing.listingType.color)
                .padding(.horizontal, AppSpacing.small)
                .padding(.vertical, AppSpacing.extraSmall)
                .background(listing.listingType.color.opacity(0.1))
                .cornerRadius(AppSpacing.radiusSmall)
                
                Spacer()
                
                // Status badge
                HStack(spacing: AppSpacing.extraSmall) {
                    Image(systemName: listing.listingStatus.icon)
                        .font(.system(size: AppSpacing.iconSmall))
                    Text(listing.listingStatus.displayName)
                        .labelSmall()
                }
                .foregroundColor(listing.listingStatus.color)
                
                // More menu
                Button(action: {
                    showingActionSheet = true
                }) {
                    Image(systemName: "ellipsis")
                        .foregroundColor(AppColors.onSurfaceVariant)
                        .font(.system(size: AppSpacing.iconMedium))
                }
            }
            
            // Title
            Text(listing.title)
                .titleMedium()
                .foregroundColor(AppColors.onSurface)
                .lineLimit(2)
            
            // Description
            Text(listing.description)
                .bodySmall()
                .foregroundColor(AppColors.onSurfaceVariant)
                .lineLimit(2)
            
            // Category and Location
            HStack(spacing: AppSpacing.medium) {
                HStack(spacing: AppSpacing.extraSmall) {
                    Image(systemName: listing.listingCategory.icon)
                        .font(.system(size: AppSpacing.iconSmall))
                        .foregroundColor(listing.listingCategory.color)
                    Text(listing.listingCategory.displayName)
                        .bodySmall()
                        .foregroundColor(AppColors.onSurfaceVariant)
                }
                
                HStack(spacing: AppSpacing.extraSmall) {
                    Image(systemName: "location.fill")
                        .font(.system(size: AppSpacing.iconSmall))
                        .foregroundColor(AppColors.primary)
                    Text(listing.city)
                        .bodySmall()
                        .foregroundColor(AppColors.onSurfaceVariant)
                }
            }
            .padding(.top, AppSpacing.extraSmall)
            
            // Date
            HStack {
                Image(systemName: "clock")
                    .font(.system(size: AppSpacing.iconSmall))
                Text(listing.formattedDate)
                    .labelSmall()
            }
            .foregroundColor(AppColors.onSurfaceVariant)
        }
        .padding(AppSpacing.medium)
        .background(AppColors.surface)
        .cornerRadiusL()
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
        .confirmationDialog("Manage Listing", isPresented: $showingActionSheet, titleVisibility: .visible) {
            // Status change options
            if listing.status != ListingStatus.active.rawValue {
                Button("Mark as Active") {
                    onStatusChange(.active)
                }
            }
            
            if listing.status != ListingStatus.resolved.rawValue {
                Button("Mark as Resolved") {
                    onStatusChange(.resolved)
                }
            }
            
            if listing.status != ListingStatus.closed.rawValue {
                Button("Mark as Closed") {
                    onStatusChange(.closed)
                }
            }
            
            Button("Delete Listing", role: .destructive) {
                onDelete()
            }
            
            Button("Cancel", role: .cancel) {}
        } message: {
            Text(listing.title)
        }
    }
}

#Preview {
    VStack(spacing: AppSpacing.medium) {
        ProfileListingCard(
            listing: Listing.sample1,
            onDelete: {},
            onStatusChange: { _ in }
        )
    }
    .padding()
    .background(AppColors.background)
}

