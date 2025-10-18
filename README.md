# FindIt - Lost and Found App (iOS)

A modern iOS app built with SwiftUI that helps people report and find lost items in their community.

> **Note:** This is the iOS version. Android version available at [Findit-Android](https://github.com/liloxo/Findit-Android)

## 📱 Screenshots

| Browse | Add Listing | Listing Details |
|--------|-------------|-----------------|
| ![Browse](screenshots/browse.png) | ![Create](screenshots/add_listing.png) | ![Details](screenshots/listing_details.png) |

| Profile | Edit Listing |
|---------|--------------|
| ![Profile](screenshots/profile.png) | ![Edit](screenshots/edit_listing.png) |

## ✨ Features

### 🔍 Browse Listings

* View all lost and found items
* Real-time search with local filtering
* Filter by type (Lost/Found)
* Filter by category
* Firebase-optimized queries

### ➕ Create Listings

* Post lost or found items
* Add detailed descriptions
* Select categories (Phone, Wallet, Keys, Bag, etc.)
* Specify location (city and area)
* Add contact information
* Set date/time when item was lost/found
* Add tags for better searchability

### 👁️ View Details

* See complete listing information
* View contact details
* See categorized information
* Display tags in flow layout
* Edit button for your own listings

### ✏️ Edit Listings

* Modify existing listings
* Change status (Active, Resolved, Closed)
* Update any field
* Smart change detection (button disabled if no changes)

### 👤 Profile

* View your posted listings
* Statistics dashboard (Active, Resolved, Closed counts)
* Segment control to filter by status
* Quick actions menu (change status, delete)
* Manage all your listings in one place

### 🎨 Modern UI

* iOS native design
* Material 3-inspired color scheme
* **Dark mode support** - Automatically adapts to system appearance
* Clean and intuitive interface
* Responsive layouts
* Smooth animations

## 🛠️ Tech Stack

### Architecture

* **MVVM Pattern** - Clean architecture with separation of concerns
* **Component-based UI** - Reusable components for consistency
* **State Management** - ObservableObject + @Published (like StateFlow)
* **Repository Pattern** - Data layer abstraction
* **Singleton ViewModels** - Persist state across tab switches

### Technologies

* **SwiftUI** - Modern declarative UI framework
* **Swift** - 100% Swift codebase
* **Firebase Firestore** - Real-time database (shared with Android)
* **Firebase Auth** - Anonymous authentication
* **Combine** - Reactive programming
* **Swift Concurrency** - async/await for async operations
* **NavigationStack** - Type-safe navigation

## 📂 Project Structure

```
Findit-Ios/
├── Core/
│   ├── Navigation/        # App routing (future)
│   └── Theme/             # Colors, Typography, Spacing
│       ├── Colors.swift
│       ├── Typography.swift
│       └── Spacing.swift
│
├── Features/
│   ├── Browse/
│   │   ├── Components/    # ListingCard, SearchBar, FilterChip, EmptyState
│   │   ├── Data/          # ListingRepository
│   │   ├── Models/        # Listing, Category, ListingType, ListingStatus
│   │   ├── ViewModels/    # BrowseState, BrowseViewModel
│   │   └── Views/         # BrowseView
│   │
│   ├── AddListing/
│   │   ├── Components/    # Form components (TypePicker, CategoryPicker, etc.)
│   │   ├── ViewModels/    # AddListingState, AddListingViewModel
│   │   └── Views/         # AddListingView
│   │
│   ├── ListingDetails/
│   │   ├── Components/    # FlowLayout, StatusPickerSection
│   │   ├── ViewModels/    # EditListingState, EditListingViewModel
│   │   └── Views/         # ListingDetailsView, EditListingView
│   │
│   ├── Profile/
│   │   ├── Components/    # ProfileListingCard, StatCard
│   │   ├── ViewModels/    # ProfileState, ProfileViewModel
│   │   └── Views/         # ProfileView
│   │
│   └── BottomNav/
│       └── Views/         # MainTabView, TabItem
│
├── Services/
│   └── Firebase/
│       ├── AuthService.swift
│       └── FirestoreService.swift
│
└── Assets.xcassets/
    └── AppIcon.appiconset/
```

## 🔄 iOS vs Android Architecture

This iOS app mirrors the Android Kotlin/Jetpack Compose version:

| Android (Kotlin) | iOS (Swift) |
|------------------|-------------|
| ViewModel + StateFlow | ObservableObject + @Published |
| data class State | struct State |
| Composable functions | View structs |
| Repository pattern | Repository pattern |
| Coroutines | async/await |
| Material 3 | Material 3-inspired custom theme |
| Navigation Compose | NavigationStack |
| Firebase SDK | Firebase SDK |
