//
//  EditListingView.swift
//  Findit-Ios
//
//  Edit existing listing screen
//

import SwiftUI

struct EditListingView: View {
    @StateObject var viewModel: EditListingViewModel
    @Environment(\.dismiss) private var dismiss
    @FocusState private var focusedField: Field?
    
    enum Field {
        case title, description, city, area, contact, tags
    }
    
    init(listing: Listing) {
        _viewModel = StateObject(wrappedValue: EditListingViewModel(listing: listing))
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: AppSpacing.large) {
                // Type Picker
                TypePickerSection(selectedType: $viewModel.state.type)
                
                // Status Picker
                StatusPickerSection(selectedStatus: $viewModel.state.status)
                
                // Title Field
                FormSection(title: "Title") {
                    TextField("e.g., iPhone 14 Pro", text: $viewModel.state.title)
                        .textFieldStyle(CustomTextFieldStyle())
                        .focused($focusedField, equals: .title)
                }
                
                // Description Field
                FormSection(title: "Description") {
                    TextEditor(text: $viewModel.state.description)
                        .frame(minHeight: 100)
                        .padding(AppSpacing.small)
                        .background(AppColors.surfaceVariant.opacity(0.5))
                        .cornerRadiusM()
                        .focused($focusedField, equals: .description)
                }
                
                // Category Picker
                CategoryPickerSection(selectedCategory: $viewModel.state.category)
                
                // Location Fields
                LocationFieldsSection(
                    city: $viewModel.state.city,
                    area: $viewModel.state.area,
                    focusField: $focusedField,
                    cityField: Field.city,
                    areaField: Field.area
                )
                
                // Date/Time Picker
                DateTimePickerSection(selectedDateTime: $viewModel.state.dateTime)
                
                // Contact Field
                FormSection(title: "Contact") {
                    TextField("Phone number", text: $viewModel.state.contact)
                        .textFieldStyle(CustomTextFieldStyle())
                        .keyboardType(.phonePad)
                        .focused($focusedField, equals: .contact)
                }
                
                // Tags Field
                TagsFieldSection(
                    tags: $viewModel.state.tags,
                    focusField: $focusedField,
                    field: Field.tags
                )
                
                // Error Message
                if let error = viewModel.state.error {
                    ErrorMessage(message: error)
                }
                
                // Save Button
                SubmitButton(
                    title: "Save Changes",
                    isValid: viewModel.state.isValid && viewModel.state.hasChanges,
                    isLoading: viewModel.state.isLoading
                ) {
                    focusedField = nil
                    Task {
                        let success = await viewModel.updateListing()
                        if success {
                            dismiss()
                        }
                    }
                }
            }
            .padding(AppSpacing.medium)
        }
        .background(AppColors.background)
        .navigationTitle("Edit Listing")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Reset") {
                    viewModel.resetChanges()
                }
                .foregroundColor(AppColors.primary)
                .disabled(!viewModel.state.hasChanges)
            }
        }
    }
}

#Preview {
    NavigationStack {
        EditListingView(listing: Listing.sample1)
    }
}

