//
//  ListingCard.swift
//  Findit-Ios
//
//  Card component to display listing information
//

import SwiftUI

struct ListingCard: View {
    let listing: Listing
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            // Header - Type badge and status
            HStack {
                // Lost/Found badge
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
                
                // Status indicator
                HStack(spacing: AppSpacing.extraSmall) {
                    Image(systemName: listing.listingStatus.icon)
                        .font(.system(size: AppSpacing.iconSmall))
                    Text(listing.listingStatus.displayName)
                        .labelSmall()
                }
                .foregroundColor(listing.listingStatus.color)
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
                .lineLimit(3)
                .padding(.top, AppSpacing.extraSmall)
            
            // Category and Location
            HStack(spacing: AppSpacing.medium) {
                // Category
                HStack(spacing: AppSpacing.extraSmall) {
                    Image(systemName: listing.listingCategory.icon)
                        .font(.system(size: AppSpacing.iconSmall))
                        .foregroundColor(listing.listingCategory.color)
                    Text(listing.listingCategory.displayName)
                        .bodySmall()
                        .foregroundColor(AppColors.onSurfaceVariant)
                }
                
                // Location
                HStack(spacing: AppSpacing.extraSmall) {
                    Image(systemName: "location.fill")
                        .font(.system(size: AppSpacing.iconSmall))
                        .foregroundColor(AppColors.primary)
                    if let area = listing.area {
                        Text("\(listing.city), \(area)")
                            .bodySmall()
                            .foregroundColor(AppColors.onSurfaceVariant)
                    } else {
                        Text(listing.city)
                            .bodySmall()
                            .foregroundColor(AppColors.onSurfaceVariant)
                    }
                }
            }
            .padding(.top, AppSpacing.small)
            
            // Footer - Date
            HStack {
                Image(systemName: "clock")
                    .font(.system(size: AppSpacing.iconSmall))
                    .foregroundColor(AppColors.onSurfaceVariant)
                Text(listing.formattedDate)
                    .labelSmall()
                    .foregroundColor(AppColors.onSurfaceVariant)
                
                Spacer()
            }
            .padding(.top, AppSpacing.extraSmall)
        }
        .padding(AppSpacing.medium)
        .background(AppColors.surface)
        .cornerRadius(AppSpacing.radiusLarge)
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    VStack(spacing: AppSpacing.medium) {
        ListingCard(listing: Listing.sample1)
        ListingCard(listing: Listing.sample2)
    }
    .padding()
    .background(AppColors.background)
}

