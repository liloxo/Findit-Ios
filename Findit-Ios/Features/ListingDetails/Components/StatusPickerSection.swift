//
//  StatusPickerSection.swift
//  Findit-Ios
//
//  Status picker component (Active/Resolved/Closed)
//

import SwiftUI

struct StatusPickerSection: View {
    @Binding var selectedStatus: ListingStatus
    
    var body: some View {
        FormSection(title: "Status") {
            Picker("Status", selection: $selectedStatus) {
                ForEach(ListingStatus.allCases, id: \.self) { status in
                    Text(status.displayName).tag(status)
                }
            }
            .pickerStyle(.segmented)
        }
    }
}

