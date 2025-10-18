//
//  CustomTextFieldStyle.swift
//  Findit-Ios
//
//  Custom text field style for forms
//

import SwiftUI

struct CustomTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(AppSpacing.medium)
            .background(AppColors.surfaceVariant.opacity(0.5))
            .cornerRadius(AppSpacing.radiusMedium)
            .foregroundColor(AppColors.onSurface)
    }
}

