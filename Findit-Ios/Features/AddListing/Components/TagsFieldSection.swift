//
//  TagsFieldSection.swift
//  Findit-Ios
//
//  Tags input field component
//

import SwiftUI

struct TagsFieldSection<T: Hashable>: View {
    @Binding var tags: String
    var focusField: FocusState<T?>.Binding
    let field: T
    
    var body: some View {
        FormSection(title: "Tags (Optional)") {
            TextField("e.g., blue, leather, samsung", text: $tags)
                .textFieldStyle(CustomTextFieldStyle())
                .focused(focusField, equals: field)
            
            Text("Separate tags with commas")
                .labelSmall()
                .foregroundColor(AppColors.onSurfaceVariant)
        }
    }
}

