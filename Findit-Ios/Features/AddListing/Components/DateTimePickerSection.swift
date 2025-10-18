//
//  DateTimePickerSection.swift
//  Findit-Ios
//
//  Date/time picker component
//

import SwiftUI

struct DateTimePickerSection: View {
    @Binding var selectedDateTime: Date
    
    var body: some View {
        FormSection(title: "When did this happen?") {
            DatePicker("", selection: $selectedDateTime, displayedComponents: [.date, .hourAndMinute])
                .datePickerStyle(.compact)
                .labelsHidden()
        }
    }
}

