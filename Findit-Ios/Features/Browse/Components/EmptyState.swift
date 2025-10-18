//
//  EmptyState.swift
//  Findit-Ios
//
//  Empty state component
//

import SwiftUI

struct EmptyState: View {
    let icon: String
    let title: String
    let message: String
    
    var body: some View {
        VStack(spacing: AppSpacing.medium) {
            Image(systemName: icon)
                .font(.system(size: 60))
                .foregroundColor(AppColors.onSurfaceVariant.opacity(0.5))
            
            Text(title)
                .titleLarge()
                .foregroundColor(AppColors.onSurface)
            
            Text(message)
                .bodyMedium()
                .foregroundColor(AppColors.onSurfaceVariant)
                .multilineTextAlignment(.center)
                .padding(.horizontal, AppSpacing.large)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    EmptyState(
        icon: "magnifyingglass",
        title: "No Results Found",
        message: "Try adjusting your search or filters to find what you're looking for."
    )
    .background(AppColors.background)
}

