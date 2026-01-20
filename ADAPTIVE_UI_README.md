# Adaptive UI Demo

A Flutter demo application that demonstrates adaptive UI behavior across different device types using a **single screen** and **single layout** approach.

## 📱 Features

- **ONE screen, ONE layout** - No widget switching based on device type
- **Value-based adaptation** - UI adapts by changing values only (columns, padding, spacing, font sizes)
- **Three device types supported:**
  - Mobile (< 600dp)
  - Tablet Portrait (≥ 600dp, portrait orientation)
  - Tablet Landscape (≥ 600dp, landscape orientation)

## 🎯 Adaptive Behavior

### Grid Columns
- **Mobile**: 2 columns
- **Tablet Portrait**: 3 columns
- **Tablet Landscape**: 4 columns

### Responsive Values
The app adapts the following values based on device type:
- **Screen Padding**: 16dp (mobile) → 24dp (tablet portrait) → 32dp (tablet landscape)
- **Grid Spacing**: 12dp → 16dp → 20dp
- **Title Font Size**: 24sp → 28sp → 32sp
- **Card Title Font Size**: 16sp → 18sp → 20sp
- **Card Subtitle Font Size**: 12sp → 14sp → 16sp

## 📁 Project Structure

```
lib/
├── core/
│   ├── device/
│   │   └── device_type.dart          # Device type detection utility
│   └── responsive/
│       └── responsive_value.dart     # Generic responsive value class
├── features/
│   └── demo/
│       └── adaptive_demo_screen.dart # Main adaptive demo screen
└── main.dart                         # App entry point
```

## 🔧 Core Components

### 1. DeviceType (`lib/core/device/device_type.dart`)
Utility class for detecting device types and orientations:
- `isMobile(context)` - Checks if device is mobile
- `isTablet(context)` - Checks if device is tablet
- `isLandscape(context)` - Checks if orientation is landscape
- `isTabletPortrait(context)` - Checks if tablet in portrait
- `isTabletLandscape(context)` - Checks if tablet in landscape

**Breakpoint**: 600dp (shortestSide)

### 2. ResponsiveValue<T> (`lib/core/responsive/responsive_value.dart`)
Generic class that returns different values based on device type:

```dart
final columns = ResponsiveValue<int>(
  mobile: 2,
  tabletPortrait: 3,
  tabletLandscape: 4,
).getValue(context);
```

### 3. AdaptiveDemoScreen (`lib/features/demo/adaptive_demo_screen.dart`)
Main screen that demonstrates adaptive UI:
- Shows current layout type at the top
- Displays a GridView with adaptive columns
- All spacing, padding, and font sizes adapt automatically

## 🚀 Running the App

```bash
# Get dependencies
flutter pub get

# Run on your preferred device
flutter run

# Or run on specific platform
flutter run -d windows
flutter run -d chrome
flutter run -d android
flutter run -d ios
```

## 🎨 Design Principles

- **Clean and minimal** - Light background with simple cards
- **No external packages** - Pure Flutter implementation
- **No state management** - Stateless widgets only
- **No business logic** - UI demonstration only
- **Responsive by default** - Adapts to any screen size

## 📝 Key Implementation Details

1. **Single Layout**: The app uses ONE `AdaptiveDemoScreen` widget for all device types
2. **Value-Based Adaptation**: Only values change (not widget structure)
3. **MediaQuery-Based**: Uses `MediaQuery` to detect screen size and orientation
4. **Type-Safe**: Generic `ResponsiveValue<T>` class ensures type safety
5. **Clean Architecture**: Organized folder structure following Flutter best practices

## 🧪 Testing Different Layouts

To test different layouts:
1. **Mobile**: Resize window to < 600px width
2. **Tablet Portrait**: Resize window to ≥ 600px width in portrait
3. **Tablet Landscape**: Resize window to ≥ 600px width in landscape

Or use Flutter DevTools to simulate different device sizes.

## 📦 Dependencies

This project uses only Flutter SDK dependencies - no external packages required!

## ✅ Requirements Met

- ✅ Single screen implementation
- ✅ Single layout (no widget switching)
- ✅ Value-based adaptation only
- ✅ GridView with adaptive columns
- ✅ Visible layout type indicator
- ✅ DeviceType utility class in correct location
- ✅ Generic ResponsiveValue<T> class
- ✅ Clean folder structure
- ✅ No external packages
- ✅ Complete, runnable code

---

**Created by**: Senior Flutter Developer  
**Date**: January 2026
