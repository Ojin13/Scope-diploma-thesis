# Scope

A Flutter mobile application submitted as part of a diploma thesis.

## Prerequisites

- Flutter SDK `3.35.0` (the version is pinned in `.fvmrc`; using [FVM](https://fvm.app/) is recommended)
- Dart SDK `^3.9.0`
- Xcode (for iOS builds) and/or Android Studio with the Android SDK (for Android builds)
- A Firebase project (Authentication, Firestore, Crashlytics, Analytics, Remote Config, App Check)

## Getting started

### 1. Fill in the redacted configuration

Several configuration files have placeholder values (`redacted`) that must be replaced with values from your own Firebase project before the app will build and run:

| File | What to replace |
| --- | --- |
| `.firebaserc` | `projects.default` - your Firebase project ID |
| `firebase.json` | `projectId` and `appId` for Android, iOS, and Dart configurations |
| `lib/firebase_options.dart` | `apiKey`, `appId`, `messagingSenderId`, `projectId`, `storageBucket`, `iosBundleId` for both Android and iOS |
| `ios/Runner/GoogleService-Info.plist` | All redacted keys (`CLIENT_ID`, `API_KEY`, `BUNDLE_ID`, `PROJECT_ID`, `GOOGLE_APP_ID`, etc.) |
| `android/app/google-services.json` | `project_number`, `project_id`, `storage_bucket`, `mobilesdk_app_id`, `package_name`, OAuth client IDs, API key, certificate hash |
| `ios/fastlane/Appfile` | `apple_id`, `itc_team_id`, `team_id` (only required if you intend to deploy through Fastlane) |
| `ios/fastlane/Fastfile` | `team_id` references (only required for Fastlane deployment) |

The easiest way to regenerate the Firebase configuration files is to run the [FlutterFire CLI](https://firebase.google.com/docs/flutter/setup) against your own Firebase project:

```sh
dart pub global activate flutterfire_cli
flutterfire configure
```

### 2. Create the environment files

Create a `.env` file in the project root for local development:

```
API_URL=http://localhost:5084/
```

And, optionally, a `.env.production` file for release builds:

```
API_URL=https://<your-production-api>.run.app
```

### 3. Install dependencies

```sh
flutter pub get
```

If you have the [Very Good CLI](https://pub.dev/packages/very_good_cli) installed, you can fetch dependencies for all workspace packages at once:

```sh
very_good packages get --recursive
```

### 4. Run code generation

The project uses `freezed`, `injectable`, `json_serializable`, `drift`, and `go_router_builder`. Generate the required files with:

```sh
dart run build_runner build --delete-conflicting-outputs
```

### 5. Run the app

```sh
flutter run
```

## Project structure

- `lib/` - application entry point and feature modules
- `packages/scope_core/` - shared core logic (data sources, repositories, domain services)
- `packages/scope_design/` - design system (colors, typography, reusable widgets)
- `test/` - unit, widget, and integration tests
- `android/`, `ios/` - platform-specific configuration

## Running tests

```sh
very_good test --recursive --optimization --test-randomize-ordering-seed random
```

