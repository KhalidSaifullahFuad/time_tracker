# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Status

This is a **fresh Flutter scaffold** — `lib/main.dart` is still the default counter app. The full design is specified in `DESIGN.md`. All feature code is yet to be written.

---

## Commands

```bash
# Run on a connected device or emulator
flutter run

# Hot reload (while app is running)
r

# Hot restart (while app is running)
R

# Build
flutter build apk           # Android APK
flutter build ios           # iOS (requires macOS)
flutter build windows       # Windows desktop

# Analyze (lint)
flutter analyze

# Run all tests
flutter test

# Run a single test file
flutter test test/widget_test.dart

# Get dependencies
flutter pub get

# Upgrade dependencies
flutter pub upgrade
```

---

## Planned Architecture

The app follows a **feature-first folder structure** inside `lib/`:

```
lib/
  main.dart               # App entry point, theme setup, router
  app/
    theme.dart            # AppTheme — colors, text styles, component themes
    router.dart           # Named routes or go_router config
  features/
    auth/                 # Sign in, Register screens
    home/                 # Task list, calendar strip
    timer/                # Active timer screen (dark mode)
    analytics/            # Work hours chart, monthly activities
    profile/              # Welcome screen, account settings
  models/                 # Pure Dart data classes (Task, Project, Tag, TimeEntry)
  widgets/                # Shared components (TaskCard, TagPill, BottomNav, etc.)
```

State management and local persistence packages have **not yet been chosen** — add them to `pubspec.yaml` before building feature logic.

---

## Design System (from DESIGN.md)

All UI must follow the spec in `DESIGN.md`. Key constants to wire up in `app/theme.dart`:

### Colors
| Token               | Hex       |
|---------------------|-----------|
| background          | `#FFFFFF` |
| surface (lavender)  | `#E3D9FF` |
| surfaceVariant      | `#DCCFFF` |
| onBackground (dark) | `#202020` |
| chartAccent (coral) | `#FF8A7A` |

### Typography
- **Display/headings:** Momcake font (must be added to `pubspec.yaml` assets and `flutter.fonts`)
- **Body/UI:** System sans-serif (Inter or SF Pro fallback)

### Spacing
- Base grid: **8px**
- Screen edge padding: **16px**
- Card internal padding: **16px**
- Cards: radius `16px`, shadow `0 2px 12px rgba(0,0,0,0.06)`
- Tag pills: radius `100px`, height `24px`, fill `#E3D9FF`
- Input fields: height `48px`, radius `10px`, border `#DCCFFF`, focus border `#202020`
- Bottom nav FAB: `56px` diameter, black fill

### Dark Mode
Only the **Active Timer screen** uses a dark theme (`#202020` background). All other screens use the light theme. Implement this as a per-route `Theme` override, not a global dark mode toggle.

---

## Screen Navigation Flow

```
Splash → Sign In → (Register)
                 ↓
              Home (Task List)
              ├── Task Detail / Active Timer  [dark theme]
              ├── Calendar View
              ├── Work Hours & Analytics
              └── Profile / Settings
                    ├── Account Settings
                    ├── Projects
                    ├── Tags Management
                    └── Change Password
```

Bottom navigation (3 tabs): **Home | Analytics | Timer (FAB)**

---

## Key Implementation Notes

- `main.dart` needs a full replacement: set up `MaterialApp` with `AppTheme`, named routes, and remove the counter scaffold.
- The Momcake font file must be obtained and registered in `pubspec.yaml` under `flutter.fonts` before any heading widget is built.
- The active timer progress bar is a custom painted widget (lavender rounded track), not a standard `LinearProgressIndicator`.
- Minimum touch targets: **44×44px** — enforce via `GestureDetector` or `InkWell` with explicit `SizedBox` wrappers on small icons.
- Linting is configured via `flutter_lints` (`analysis_options.yaml`). Run `flutter analyze` before committing.
