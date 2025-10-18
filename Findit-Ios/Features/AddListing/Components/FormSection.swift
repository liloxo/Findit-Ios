//
//  FormSection.swift
//  Findit-Ios
//
//  Reusable form section with label
//

import SwiftUI

struct FormSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(title)
                .labelLarge()
                .foregroundColor(AppColors.onSurface)
            
            content
        }
    }
}

