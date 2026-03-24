# Ananke iOS App

A beautiful habit and activity tracking app built with SwiftUI. Track timed activities, simple tallies, and measured progress - all with an elegant, warm design aesthetic.

## Features

### Activity Types
- **Timed Activities** - Track time spent (reading, meditation, etc.)
- **Simple Tallies** - Count occurrences (daily habits, tasks)
- **Measured Tallies** - Track quantities (distance, volume, weight)

### Core Features
- ✅ Beautiful heatmap visualizations (12-week activity grid)
- ✅ Custom timer with circular progress ring
- ✅ Weekly goals with progress tracking
- ✅ Activity stacks for organization
- ✅ Recurring plans with reminders
- ✅ Routine packs (Marcus Aurelius, Maya Angelou, etc.)
- ✅ Activity templates for quick setup
- ✅ Custom color picker with emoji symbols
- ✅ Today view with active timers
- ✅ All sessions view grouped by date
- ✅ Tags view organized by type and stack

## Project Structure

```
Ananke-iOS/
├── App/
│   ├── AnankeApp.swift          # App entry point
│   └── Theme.swift              # Design system & colors
├── Models/
│   ├── Models.swift             # Data models
│   └── Templates.swift          # Activity templates & routine packs
├── ViewModels/
│   └── ActivityStore.swift      # State management
├── Views/
│   ├── MainTabView.swift        # Custom tab bar
│   ├── Onboarding/
│   │   └── OnboardingView.swift
│   ├── Activities/
│   │   └── ActivitiesListView.swift
│   ├── ActivityDetail/
│   │   ├── ActivityDetailView.swift
│   │   └── AllSessionsView.swift
│   ├── AddActivity/
│   │   ├── SelectActivityTypeView.swift
│   │   ├── AddActivityFormView.swift
│   │   ├── ColorPickerSheet.swift
│   │   ├── RecurringPlanView.swift
│   │   └── SelectStackView.swift
│   ├── Habits/
│   │   └── RoutinePackDetailView.swift
│   ├── Today/
│   │   └── TodayView.swift
│   ├── Tags/
│   │   └── TagsView.swift
│   └── Settings/
│       └── SettingsView.swift
├── Components/
│   └── Components.swift         # Reusable UI components
└── Utilities/
    └── Theme.swift              # Color extensions
```

## Setup Instructions

### 1. Create Xcode Project
1. Open Xcode
2. Create new iOS App project
3. Name: **Ananke**
4. Interface: **SwiftUI**
5. Language: **Swift**

### 2. Add Files
1. Delete the default `ContentView.swift`
2. Drag all folders from this repository into your Xcode project
3. Ensure "Copy items if needed" is checked

### 3. Build & Run
1. Select your target device (iPhone 15 Pro recommended)
2. Press ⌘R to build and run

## Design System

### Colors
- **Background**: Warm beige `#FBF7F0`
- **Tan/Border**: `#E8DCC4`
- **Activity Colors**: 8 preset colors for customization
- **Type Colors**:
  - Timed: Purple `#9B6BD8`
  - Tally: Red `#E85D75`
  - Measured: Blue `#4A90E2`

### Components
- `HeatmapGrid` - 12-week activity visualization
- `CircularText` - Text around timer ring
- `GoalRing` - Progress ring for weekly goals
- `DayPicker` - 7-day week selector
- `CardView` - Consistent card styling
- `SessionRow` - Session list item

## Data Persistence

All data is stored locally using:
- `UserDefaults` for activities and stacks
- `@AppStorage` for onboarding state
- `@StateObject` and `@Published` for reactive state

**No backend required** - Everything runs offline!

## Future Backend Integration

When ready to add Supabase:
1. Add `supabase-swift` package
2. Create `SupabaseService.swift`
3. Sync activities and sessions to cloud
4. Pull tasks/calendar from web app

## Screenshots

All screens implemented from Figma:
- ✅ Onboarding welcome
- ✅ Empty activities state
- ✅ Activities list with heatmaps
- ✅ Activity type selection
- ✅ Template browser
- ✅ Routine pack details
- ✅ Activity creation form
- ✅ Color picker (Grid/Spectrum/Sliders)
- ✅ Recurring plan setup
- ✅ Stack selector
- ✅ Activity detail with timer
- ✅ All sessions grouped by date
- ✅ Today view with active timer
- ✅ Tags organized by type
- ✅ Settings

## License

Built for Ananke. All rights reserved.
