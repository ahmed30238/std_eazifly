# Eazifly Student

Eazifly Student is a Flutter app for students and parents on an educational platform: browse programs, subscribe and pay, attend sessions and meetings, take quizzes, read or listen to library content, chat with instructors, and follow progress. Arabic and English, with RTL.

> **Screenshots:** add images under `docs/screenshots/` and the table below will render.

## Screenshots

| Home | Programs | Subscription | Session |
| --- | --- | --- | --- |
| ![Home](docs/screenshots/home.png) | ![Programs](docs/screenshots/programs.png) | ![Subscription](docs/screenshots/subscription.png) | ![Session](docs/screenshots/session.png) |

## What it does

- Programs and packages: browse programs, package details, group packages, and programs awaiting review.
- Subscriptions: plan selection, subscription details, renewals and payment confirmation, with payment handled through the Geidea SDK.
- Sessions and meetings: lecture screens, meeting details and schedules, and appointment booking with instructors.
- Quizzes: quiz details and corrected quiz results.
- Library: audio and document content, with audio playback and recording (`just_audio`, `flutter_sound`, `record`).
- Chat with instructors, including voice messages.
- Goals and progress: goal details with charts, plus a leaderboard.
- Coupons: coupon history and redemption.
- Multiple student profiles under one account, with child profile management.
- Push notifications through Firebase Cloud Messaging, plus in-app messaging.

## Stack

- Flutter and Dart: 891 Dart files, about 74k lines, 242 commits.
- Architecture: Clean Architecture with `data`, `domain` and `presentation` layers, repository pattern, and `dartz` `Either` for error handling.
- State management: `flutter_bloc` (Cubit per feature), dependency injection with `get_it`.
- Networking: `dio` with interceptors and retry, a single network layer, `requests_inspector` in debug.
- Storage: `get_storage`.
- Payments: `geideapay`.
- Firebase: Cloud Messaging, In-App Messaging, Analytics, Crashlytics, plus local notifications.
- UI: `flutter_screenutil`, `google_fonts`, `syncfusion_flutter_charts`, `lottie`, `shimmer`, `cached_network_image`, `carousel_slider`, `flutter_svg`, `flutter_html`, `webview_flutter`, `timeline_tile`, `percent_indicator`, `badges`.
- Media and files: `image_picker`, `file_picker`, `open_file`, `share_plus`, `url_launcher`, `path_provider`, `permission_handler`.
- Localization: gen-l10n with `app_en.arb` and `app_ar.arb`, Arabic and English, RTL.
- Release tooling: Shorebird code push (`shorebird_code_push`, `shorebird.yaml`) and a GitHub Actions pipeline (`ci-cd.yml`) that builds, patches with Shorebird and uploads to Google Play through fastlane.

## Engineering notes

**Layered structure.** `lib/domain` holds entities and repository contracts, `lib/data` holds models, data sources and repository implementations, `lib/presentation` holds the Cubits and views, and `lib/core` holds the network layer, DI, theme, localization, endpoints and shared services. Failures are returned as `Either<Failure, T>` rather than thrown, so each Cubit decides how to render an error.

**One network layer.** Requests go through a single Dio-based wrapper with an auth interceptor, a retry interceptor and connectivity checks, with endpoints centralised in `lib/core/network/end_points.dart`.

**Payments.** The Geidea SDK handles the payment step in the app. Merchant keys are not stored in the repository; the app receives the settings it needs from the backend at runtime (`lib/core/enums/geidea_keys.dart` only defines the field names).

**Release pipeline.** `ci-cd.yml` decodes the upload keystore from a repository secret, writes `key.properties` at build time, builds the release, pushes a Shorebird patch and uploads the bundle to Google Play with the service account held in secrets. No credentials are committed.

**Localization.** All strings live in ARB files and the generated localizations, with layout direction driven by the locale.

## Project structure

```
lib/
  core/            network, endpoints, DI (get_it), theme, lang, enums, shared widgets
  data/            models, data sources, repository implementations
  domain/          entities, repository contracts, use cases
  presentation/
    controller/    Cubit per feature (programs, subscriptions, payments, lectures, meetings, chat, library, quizzes, goals, coupons, notifications)
    view/          screens grouped by feature
test/              default widget test only
.github/workflows/ ci-cd.yml (build, Shorebird patch, Play upload)
```

## Getting started

Requirements: Flutter with Dart 3.x, an Android or iOS toolchain, a Firebase project, and a backend that serves the API this app talks to.

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter gen-l10n
```

Firebase: the repository includes `android/app/google-services.json` and `lib/firebase_options.dart` for the app's own Firebase project. For your own build, replace them with your configuration.

Backend: the API base URL lives in `lib/core/network/api_constances.dart`.

Payments: Geidea credentials are supplied by the backend; without a backend that returns valid settings, the payment flow cannot complete.

```bash
flutter run
```

Release builds rely on the repository secrets referenced in `ci-cd.yml` (keystore, keystore passwords, alias, Shorebird token, Play service account).

## Testing

Only the default `test/widget_test.dart` is present. There is no unit or widget test coverage yet.

## Known issues

- `l10n.yaml` uses a Windows-style path (`lib\core\lang`), so `flutter gen-l10n` fails on macOS and Linux until it is changed to `lib/core/lang`.
- The app requires the backend for auth, programs, subscriptions and content; there is no offline mode.
- No iOS build configuration for Firebase is checked in (`GoogleService-Info.plist` is absent), so an iOS run needs that file added.
