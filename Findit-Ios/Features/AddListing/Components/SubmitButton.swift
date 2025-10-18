//
//  SubmitButton.swift
//  Findit-Ios
//
//  Submit button component for forms
//

import SwiftUI

struct SubmitButton: View {
    let title: String
    let isValid: Bool
    let isLoading: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack {
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: AppColors.onPrimary))
                } else {
                    Text(title)
                        .titleMedium()
                }
            }
            .foregroundColor(AppColors.onPrimary)
            .frame(maxWidth: .infinity)
            .frame(height: AppSpacing.buttonMedium)
            .background(isValid ? AppColors.primary : AppColors.onSurfaceVariant.opacity(0.3))
            .cornerRadiusM()
        }
        .disabled(!isValid || isLoading)
    }
}

