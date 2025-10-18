//
//  LocationFieldsSection.swift
//  Findit-Ios
//
//  Location fields component (city and area)
//

import SwiftUI

struct LocationFieldsSection<T: Hashable>: View {
    @Binding var city: String
    @Binding var area: String
    var focusField: FocusState<T?>.Binding
    let cityField: T
    let areaField: T
    
    var body: some View {
        FormSection(title: "Location") {
            TextField("City", text: $city)
                .textFieldStyle(CustomTextFieldStyle())
                .focused(focusField, equals: cityField)
            
            TextField("Area (Optional)", text: $area)
                .textFieldStyle(CustomTextFieldStyle())
                .focused(focusField, equals: areaField)
        }
    }
}

