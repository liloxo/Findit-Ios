//
//  StatCard.swift
//  Findit-Ios
//
//  Stats card component for profile
//

import SwiftUI

struct StatCard: View {
    let title: String
    let count: Int
    let color: Color
    
    var body: some View {
        VStack(spacing: AppSpacing.extraSmall) {
            Text("\(count)")
                .font(AppTypography.headlineLarge)
                .foregroundColor(color)
            
            Text(title)
                .labelMedium()
                .foregroundColor(AppColors.onSurfaceVariant)
        }
        .frame(maxWidth: .infinity)
        .padding(AppSpacing.medium)
        .background(AppColors.surface)
        .cornerRadiusL()
        .shadow(color: Color.black.opacity(0.05), radius: 4, x: 0, y: 2)
    }
}

#Preview {
    HStack {
        StatCard(title: "Active", count: 5, color: AppColors.success)
        StatCard(title: "Resolved", count: 2, color: AppColors.info)
    }
    .padding()
    .background(AppColors.background)
}

