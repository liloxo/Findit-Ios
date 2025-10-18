//
//  ErrorMessage.swift
//  Findit-Ios
//
//  Error message component
//

import SwiftUI

struct ErrorMessage: View {
    let message: String
    
    var body: some View {
        Text(message)
            .bodyMedium()
            .foregroundColor(AppColors.error)
            .padding(AppSpacing.medium)
            .frame(maxWidth: .infinity)
            .background(AppColors.errorContainer)
            .cornerRadiusM()
    }
}

