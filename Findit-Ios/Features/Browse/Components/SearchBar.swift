//
//  SearchBar.swift
//  Findit-Ios
//
//  Search input component
//

import SwiftUI

struct SearchBar: View {
    @Binding var text: String
    var placeholder: String = "Search listings..."
    
    var body: some View {
        HStack(spacing: AppSpacing.small) {
            // Search icon
            Image(systemName: "magnifyingglass")
                .foregroundColor(AppColors.onSurfaceVariant)
                .font(.system(size: AppSpacing.iconMedium))
            
            // Text field
            TextField(placeholder, text: $text)
                .bodyMedium()
                .foregroundColor(AppColors.onSurface)
            
            // Clear button
            if !text.isEmpty {
                Button(action: {
                    text = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(AppColors.onSurfaceVariant)
                        .font(.system(size: AppSpacing.iconMedium))
                }
            }
        }
        .padding(AppSpacing.medium)
        .background(AppColors.surfaceVariant.opacity(0.5))
        .cornerRadius(AppSpacing.radiusMedium)
    }
}

#Preview {
    VStack {
        SearchBar(text: .constant(""))
        SearchBar(text: .constant("iPhone"))
    }
    .padding()
    .background(AppColors.background)
}

