//
//  TypePickerSection.swift
//  Findit-Ios
//
//  Type picker component (Lost/Found)
//

import SwiftUI

struct TypePickerSection: View {
    @Binding var selectedType: ListingType
    
    var body: some View {
        FormSection(title: "Type") {
            Picker("Type", selection: $selectedType) {
                ForEach(ListingType.allCases, id: \.self) { type in
                    Text(type.displayName).tag(type)
                }
            }
            .pickerStyle(.segmented)
        }
    }
}

