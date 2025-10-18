//
//  AddListingView.swift
//  Findit-Ios
//
//  Add new listing screen
//

import SwiftUI

struct AddListingView: View {
    @ObservedObject private var viewModel = AddListingViewModel.shared
    @FocusState private var focusedField: Field?
    
    enum Field {
        case title, description, city, area, contact, tags
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                ScrollView {
                    VStack(spacing: AppSpacing.large) {
                        // Type Picker
                        TypePickerSection(selectedType: $viewModel.state.type)
                        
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
                        
                        // Submit Button
                        SubmitButton(
                            title: "Create Listing",
                            isValid: viewModel.state.isValid,
                            isLoading: viewModel.state.isLoading
                        ) {
                            focusedField = nil
                            Task {
                                await viewModel.createListing()
                            }
                        }
                    }
                    .padding(AppSpacing.medium)
                }
                .background(AppColors.background)
                
                // Success Overlay
                if viewModel.state.showSuccess {
                    SuccessOverlay(
                        title: "Listing Created!",
                        message: "Your listing has been posted successfully"
                    )
                }
            }
            .navigationTitle("Add Listing")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Reset") {
                        viewModel.resetForm()
                    }
                    .foregroundColor(AppColors.primary)
                }
            }
        }
    }
}

#Preview {
    AddListingView()
}
