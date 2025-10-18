//
//  SuccessOverlay.swift
//  Findit-Ios
//
//  Success message overlay component
//

import SwiftUI

struct SuccessOverlay: View {
    let title: String
    let message: String
    
    var body: some View {
        VStack(spacing: AppSpacing.medium) {
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(AppColors.success)
            
            Text(title)
                .headlineMedium()
                .foregroundColor(AppColors.onSurface)
            
            Text(message)
                .bodyMedium()
                .foregroundColor(AppColors.onSurfaceVariant)
                .multilineTextAlignment(.center)
        }
        .padding(AppSpacing.extraLarge)
        .background(AppColors.surface)
        .cornerRadiusL()
        .shadow(radius: 10)
        .padding(AppSpacing.large)
        .transition(.scale.combined(with: .opacity))
    }
}

