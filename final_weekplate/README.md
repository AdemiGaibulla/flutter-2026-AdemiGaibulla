# WeekPlate

WeekPlate is a meal planning application that helps users explore recipes and organize their meals for the week.

## Screenshots

Add screenshots of the following screens:

1. Login Screen
2. Meals Catalogue
3. Meal Details
4. Week Plan

Save screenshots in `docs/screenshots/` and update the image paths below.

| Login | Meals Catalogue |
|---|---|
| ![Login](docs/screenshots/login.png) | ![Meals](docs/screenshots/meals.png) |

| Meal Details | Week Plan |
|---|---|
| ![Meal Details](docs/screenshots/meal_details.png) | ![Week Plan](docs/screenshots/week_plan.png) |

## Features

- User authentication with secure token storage.
- Browse meals using TheMealDB API.
- Search meals with a debounce delay.
- View meal details, ingredients, and instructions.
- Create, edit, and delete weekly meal plans.
- Offline meal catalogue cache.
- Fake mode for testing without real API requests.
- Profile and settings.
- English, Russian, and Kazakh localization.
- Light and dark themes.
- Adaptive layouts for different screen sizes.

## Tech Stack

- Flutter and Dart
- HTTP package
- TheMealDB API
- MockAPI
- Flutter Secure Storage
- SharedPreferences
- Path Provider
- ChangeNotifier for state management

## Architecture

The project uses a feature-first architecture.

- `core/` — API client, configuration, exceptions, and local storage.
- `features/auth/` — authentication, login, and token management.
- `features/meals/` — meal catalogue, models, repositories, state, and screens.
- `features/week_plan/` — weekly planning, models, repositories, state, and screens.
- `features/profile/` — profile and settings screens.
- `app/` — application setup, theme, and localization.

Repositories separate data access from the UI. ChangeNotifier manages application state, and dependencies are passed through constructors.
## Getting Started

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio or another Flutter-compatible IDE

### Run the application

```bash
flutter pub get
flutter run
```

### Run in fake mode

```bash
flutter run --dart-define=USE_FAKES=true
```

### Build a release APK

```bash
flutter build apk --release --target-platform android-arm64 --obfuscate --split-debug-info=build/symbols/1.1.0
```

## Testing

Run all tests:

```bash
flutter test
```

Run static analysis:

```bash
flutter analyze
```

Format the code:

```bash
dart format .
```

## Release

Current release: **v1.1.0**

The Android ARM64 release APK and obfuscation symbols are available in GitHub Releases.

See [CHANGELOG.md](CHANGELOG.md) for version history.

## Team

| Member | Responsibility |
|---|---|
| Ademi Gaibulla | Add your actual responsibilities |
| Add teammate name | Add their actual responsibilities |

## Decisions

See [docs/decisions.md](docs/decisions.md) for the project's architecture and implementation decisions.