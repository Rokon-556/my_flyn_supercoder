# super_coder_assignment

A new Flutter project.

## Getting Started

## Installation and Run Instructions
1. Ensure you have Flutter 3.x installed on your machine
2. Clone this repository
3. Navigate to the project directory
4. Run the following commands:
```
flutter pub get
flutter run
```

## Project Structure
lib/
├── app/
│   ├── app_pages.dart       # Route definitions
│   ├── app_routes.dart      # Route name constants
│   ├── app_theme.dart       # Theme configuration
│   └── bindings/
│       └── initial_binding.dart  # Dependency injection setup
├── core/
│   └── widgets/
│       ├── segmented_tabs.dart   # Custom tab widget
│       └── sticky_bottom_button.dart  # Reusable button widget
├── features/
│   ├── campaigns/
│   │   ├── controllers/
│   │   │   └── campaigns_controller.dart
│   │   ├── models/
│   │   │   └── campaign_model.dart
│   │   ├── views/
│   │   │   ├── campaign_card.dart
│   │   │   └── campaigns_page.dart
│   │   └── widgets/
│   ├── dashboard/
│   │   ├── controllers/
│   │   │   └── my_controller.dart
│   │   ├── views/
│   │   │   └── my_page.dart
│   │   └── widgets/
│   │       ├── setting_tile.dart
│   │       └── stat_counter.dart
│   ├── my_info/
│   │   ├── controllers/
│   │   │   ├── basic_info_controller.dart
│   │   │   └── password_controller.dart
│   │   └── views/
│   │       ├── basic_info_page.dart
│   │       ├── my_info_page.dart
│   │       └── password_page.dart
│   └── splash/
│       └── views/
│           └── splash_page.dart
├── main.dart              # Application entry point
└── utils/
    ├── formatters.dart    # Text input formatters
    ├── strings.dart       # String constants
    └── validators.dart    # Form validation functions

## Implementation Details
## Architecture
This application is built using the GetX architecture pattern, which provides:

- State Management : Using reactive ( Rx ) variables and .obs properties
- Dependency Injection : Using Get.put() , Get.lazyPut() , and bindings
- Route Management : Using GetPage and named routes
- Persistence : Using GetStorage for simple data storage
## Key Components Theme
- Implemented Material 3 design system with light theme
- Custom theme components for AppBar, Input fields, Buttons, Cards, etc.
- Consistent spacing and radius values throughout the app Navigation
- Bottom navigation for main sections (Dashboard, Campaigns, My Info)
- Page transitions with fade animation
- Proper back button handling State Management
- Controllers for each feature section
- Reactive state variables for UI updates
- Form controllers with validation UI Components
- Reusable widgets like SegmentedTabs , StickyBottomButton
- Feature-specific components like StatCounter , SettingTile , CampaignCard
- Form fields with validation and formatting
### Assumptions and Decisions
1. Mock Data : Created mock campaign data and user information since no backend integration was specified
2. Form Validation :
   
   - Email validation with regex pattern
   - Phone number validation and formatting
   - Password validation with requirements for length, uppercase, lowercase, and special characters
3. Persistence :
   
   - Used GetStorage for storing user information and settings
   - Implemented simple data loading and saving mechanisms
4. UI/UX :
   
   - Implemented responsive layouts that adapt to different screen sizes
   - Added loading indicators where appropriate
   - Included form validation feedback
   - Implemented proper keyboard handling for forms
5. Localization :
   
   - Prepared for localization with string constants in a central location
   - Used the intl package for potential future localization    
# my_flyn_supercoder
