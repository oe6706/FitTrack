# FitTrack 🏋️

**A Flutter Fitness Tracking Application**

FitTrack is a fitness tracking mobile application designed to help users manage their workouts, monitor their body weight, and track their fitness progress through a simple and modern interface.

## ✨ Features

- **User Authentication:** User registration, form validation, and session management.
- **Workout Library:** Browse and explore available exercises.
- **Workout Details:** View exercise information and start workout sessions.
- **Workout Timer:** Track workout duration, sets, and rest periods.
- **Progress Tracking:** Monitor weight changes through a visual progress chart.
- **User Profiles:** Manage personal information and fitness data.
- **Data Persistence:** Save user information and weight history locally.
- **Remote API Integration:** Fetch additional exercise data using Dio.
- **State Management:** Manage application state using Riverpod.
- **Navigation:** Structured navigation and route protection using GoRouter.


## 📱 Screenshots

| Onboarding | Home |
|---|---|
| ![Onboarding](screenshots/onboarding.png) | ![Home](screenshots/home.png) |

| Workouts | Workout Details |
|---|---|
| ![Workouts](screenshots/workouts.png) | ![Workout Details](screenshots/workout_details.png) |

| Progress | Weight Progress |
|---|---|
| ![Progress](screenshots/progress.png) | ![Weight Progress](screenshots/weight_progress.png) |

### Profile

![Profile](screenshots/profile.png)


## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform UI development |
| Dart | Programming language |
| Riverpod | State management |
| GoRouter | Navigation and routing |
| Dio | HTTP requests and API integration |
| SharedPreferences | Local data persistence |
| CustomPainter | Progress chart visualization |

## 📁 Project Structure

```text
lib/
├── models/
├── providers/
├── repositories/
├── router/
├── screens/
├── services/
├── widgets/
├── app_constants.dart
└── main.dart

assets/
└── images/
    └── exercises/

test/
└── widget_test.dart
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code

### Installation

1. Clone the repository:

```bash
git clone https://github.com/oe6706/FitTrack.git
```

2. Navigate to the project directory:

```bash
cd FitTrack
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

**Note:** An internet connection is required for fetching remote exercise data from the API.

## 🧪 Testing

Run the following commands to analyze and test the application:

```bash
flutter analyze
```

```bash
flutter test
```

## 👨‍💻 Developer

**Omar Emad (OMVR)**

GitHub: [@oe6706](https://github.com/oe6706)

## 📌 Repository

[https://github.com/oe6706/FitTrack](https://github.com/oe6706/FitTrack)

---

*FitTrack – Track your workouts. Monitor your progress. Stay consistent.*