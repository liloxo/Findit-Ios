//
//  CategoryPickerSection.swift
//  Findit-Ios
//
//  Category picker component
//

import SwiftUI

struct CategoryPickerSection: View {
    @Binding var selectedCategory: Category
    
    var body: some View {
        FormSection(title: "Category") {
            Menu {
                ForEach(Category.allCases, id: \.self) { category in
                    Button(action: {
                        selectedCategory = category
                    }) {
                        HStack {
                            Image(systemName: category.icon)
                            Text(category.displayName)
                        }
                    }
                }
            } label: {
                HStack {
                    Image(systemName: selectedCategory.icon)
                        .foregroundColor(selectedCategory.color)
                    Text(selectedCategory.displayName)
                        .foregroundColor(AppColors.onSurface)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(AppColors.onSurfaceVariant)
                }
                .padding(AppSpacing.medium)
                .background(AppColors.surfaceVariant.opacity(0.5))
                .cornerRadiusM()
            }
        }
    }
}

