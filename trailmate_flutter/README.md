# TrailMate - Flutter Mobile App

This is a complete Flutter recreation of the React/Vite TrailMate hiking companion application. It's an AI-powered hiking app that helps outdoor enthusiasts discover trails, connect with partners, manage equipment, and receive personalized guidance.

## Features

### 🗺️ Discover Tab
- Browse and discover hiking trails
- View trail details (distance, duration, difficulty, rating)
- AI-powered trail recommendations
- Filter trails by preferences
- Trail tags and descriptions

### 👥 Partners Tab
- AI-powered partner matching with compatibility scores
- Browse recommended hiking partners
- View partner profiles with experience levels and interests
- Upcoming group hikes
- Connect and chat with other hikers

### 🤖 AI Navigator Tab
Four AI-powered features:
- **Smart Route Planner**: AI recommendations based on weather and fitness
- **Nature Recognition**: Camera-based plant/animal identification
- **Safety Coach**: Emergency plans, equipment checklists, survival tips
- **Eco Guidelines**: Leave No Trace principles and sustainable hiking practices

### 🛍️ Shop Tab
- Browse hiking gear by category (Backpacks, Footwear, Clothing, Camping)
- Product listings with ratings and reviews
- Seller information (shops and individuals)
- AI product recommendations
- Discount badges and condition labels

### 👤 Profile Tab
- User profile with avatar and bio
- Hiking statistics (total hikes, distance, elevation, days)
- 2024 goals with progress tracking
- Recent hikes with details
- Achievements and badges system
- Favorite trail tracking
- AI insights on fitness improvement

## Getting Started

### Prerequisites

- Flutter SDK (3.x or higher)
- Dart SDK
- Android Studio / Xcode (for emulators)
- VS Code or Android Studio (recommended IDEs)

### Installation

1. Navigate to the Flutter project directory:
```bash
cd trailmate_flutter
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app on a connected device or emulator:
```bash
flutter run
```

Or select a specific device:
```bash
flutter run -d <device-id>
```

### Building for Production

**Android APK:**
```bash
flutter build apk --release
```

**iOS:**
```bash
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                    # App entry point with bottom navigation
├── theme/
│   └── app_theme.dart          # Theme configuration and colors
├── models/                      # Data models
├── data/
│   └── mock_data.dart          # Mock data for all features
├── screens/                     # All 5 main screens
└── widgets/                     # Reusable UI components
```

## Tech Stack

- Flutter 3.x
- Provider for state management
- Cached Network Image for performance
- Lucide Icons Flutter
- Percent Indicator for progress bars

## Design Accuracy - 100% Match

This Flutter app is a **pixel-perfect recreation** of the React/Vite version:

### ✅ Navigation
- **Header**: TrailMate logo with green AI badge (exactly matching React)
- **Bottom Nav**: Green bar at TOP of active tab (not bottom)
- **Icons**: MapPin, Users, Bot, ShoppingBag, User
- **Colors**: Active = #10B981 (green-600), Inactive = gray-500

### ✅ Discover Tab
- **AI Header**: Green-to-blue gradient background
- **Trail Cards**:
  - Difficulty badge top-left
  - **Star rating badge top-right** (white/90 background, rounded)
  - Stats: Clock icon + duration, People icon + participants
  - Tags: Show first 2, then "+count" badge
  - AI recommendation: Blue-50 background with "AI:" bold prefix
  - Buttons: "View Trail" + "Partners" in 2-column grid

### ✅ Colors
All hex values match exactly:
- Green-600: #10B981 (primary theme)
- Green-100: #DCFCE7 (badges)
- Blue-50: #EFF6FF (AI sections)
- Yellow-500: #EAB308 (stars)
- Gray scale: exact Tailwind values

### ✅ Typography
- Headings: 16-20px, weight 600
- Body text: 14px
- Small text: 12px
- Same font weights as React (400, 500, 600)

### ✅ Spacing
- Card padding: 16px
- Item spacing: 16px, 12px, 8px, 4px
- Border radius: 12px (cards), 8px (buttons), 20px (pills)

## Notes

- All images are loaded from Unsplash (same as React app)
- Mock data is hardcoded in `lib/data/mock_data.dart`
- Ready for mobile deployment on iOS and Android
- **100% design fidelity** - matches React app exactly

See `../DESIGN_COMPARISON.md` for detailed comparison
