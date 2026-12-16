# FitTrack 🏋️

**FitTrack** is a fitness and workout tracking application built with Flutter. It helps users organize their workouts, track their weight progress, and maintain a healthy lifestyle.

The application provides an Arabic user interface with a modern dark design and orange accents.

## ✨ Features

- **User Registration:** Create personal accounts with name, height, and weight.
- **Multiple User Accounts:** Save and switch between different user profiles.
- **Workout Library:** Browse exercises and view workout details.
- **Exercise API Integration:** Retrieve exercise data using an external API.
- **Workout Sessions:** Start workouts, track session duration, manage sets, and complete sessions.
- **Progress Tracking:** Monitor weight changes and maintain a weight history.
- **Profile Management:** View and update personal information.
- **Local Storage:** Save user accounts and individual weight records locally.
- **Form Validation:** Validate registration inputs.
- **Navigation & Route Protection:** Manage navigation using GoRouter.

## 🛠️ Technologies & Packages

| Technology | Usage |
|---|---|
| Flutter & Dart | Application development |
| Riverpod | State management |
| GoRouter | Navigation and routing |
| Dio | API requests |
| SharedPreferences | Local data storage |
| Material UI | UI components |

## 📁 Project Structure

```text
lib/
├── models/
├── providers/
├── repositories/
├── router/
├── screens/
├── utils/
├── widgets/
├── app_constants.dart
└── main.dart

assets/
└── images/
    └── exercises/

test/
└── widget_test.dart
```

## 🚀 Installation & Setup

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android Emulator or a physical device

### Steps

1. Clone the repository:

```bash
git clone YOUR_REPOSITORY_URL
```

2. Open the project directory:

```bash
cd fit_track
```

3. Install the dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

**Note:** An internet connection is required for features that retrieve exercise data from the external API. Locally stored data and bundled exercise assets are available without API access.

## 🧪 Testing & Code Analysis

Run the automated tests:

```bash
flutter test
```

Check code quality:

```bash
flutter analyze
```

## 🎨 UI Design

- Arabic user interface.
- Dark theme.
- Orange accent color.
- Exercise images stored in local assets.
- User-friendly workout and progress screens.

## 📌 Project Details

- **Project:** FitTrack
- **Version:** 1.0.0
- **Framework:** Flutter
- **Language:** Dart
- **Project Type:** Academic Mobile Application

---

**FitTrack — Track your workouts. Monitor your progress. Stay consistent.**