//
//  FilterChip.swift
//  Findit-Ios
//
//  Filter chip component
//

import SwiftUI

struct FilterChip: View {
    let title: String
    let icon: String?
    let isSelected: Bool
    let action: () -> Void
    
    init(
        title: String,
        icon: String? = nil,
        isSelected: Bool = false,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.icon = icon
        self.isSelected = isSelected
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: AppSpacing.extraSmall) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: AppSpacing.iconSmall))
                }
                
                Text(title)
                    .labelMedium()
            }
            .foregroundColor(isSelected ? AppColors.onPrimary : AppColors.onSurfaceVariant)
            .padding(.horizontal, AppSpacing.medium)
            .padding(.vertical, AppSpacing.small)
            .background(isSelected ? AppColors.primary : AppColors.surfaceVariant.opacity(0.5))
            .cornerRadius(AppSpacing.radiusSmall)
        }
    }
}

// Filter group for multiple chips
struct FilterChipGroup: View {
    let title: String
    let chips: [(String, String?, Bool, () -> Void)] // (title, icon, isSelected, action)
    
    var body: some View {
        VStack(alignment: .leading, spacing: AppSpacing.small) {
            Text(title)
                .labelLarge()
                .foregroundColor(AppColors.onSurface)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppSpacing.small) {
                    ForEach(chips.indices, id: \.self) { index in
                        FilterChip(
                            title: chips[index].0,
                            icon: chips[index].1,
                            isSelected: chips[index].2,
                            action: chips[index].3
                        )
                    }
                }
            }
        }
    }
}

#Preview {
    VStack(spacing: AppSpacing.large) {
        FilterChip(title: "Lost", icon: "exclamationmark.circle", isSelected: false, action: {})
        FilterChip(title: "Found", icon: "checkmark.circle", isSelected: true, action: {})
        
        FilterChipGroup(
            title: "Type",
            chips: [
                ("All", nil, true, {}),
                ("Lost", "exclamationmark.circle", false, {}),
                ("Found", "checkmark.circle", false, {})
            ]
        )
    }
    .padding()
    .background(AppColors.background)
}

