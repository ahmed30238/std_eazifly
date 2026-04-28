# Eazifly Student

**Eazifly Student** is a comprehensive Flutter mobile application designed for educational service management. It connects students with instructors, facilitates program subscriptions, manages sessions, assignments, quizzes, and provides a rich library of educational content. The app supports real-time chat, video meetings, progress tracking, and seamless payment processing.

**Target Users:** Students (or their parents/guardians) subscribing to educational programs and services.

---

## 📋 Table of Contents

- [Project Title & Description](#project-title--description)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Architecture Overview](#architecture-overview)
- [Project Structure](#project-structure)
- [Setup & Installation](#setup--installation)
- [Environment Configuration](#environment-configuration)
- [State Management](#state-management)
- [API Integration](#api-integration)
- [Localization](#localization)
- [Assets Handling](#assets-handling)
- [Known Issues / Limitations](#known-issues--limitations)
- [Future Improvements](#future-improvements)
- [Contributing Guidelines](#contributing-guidelines)
- [Code Guidelines](#code-guidelines)
- [Contact / Maintainer](#contact--maintainer)

---

## 1. Project Title & Description

**Eazifly Student** is a feature-rich educational platform that enables:

- **Program Discovery & Subscription:** Browse and subscribe to educational programs with flexible payment plans
- **Session Management:** View, join, and manage live sessions with instructors
- **Progress Tracking:** Track goals, complete lessons, submit assignments, and take quizzes
- **Library Access:** Access audio files, menus, documents, and favorite content
- **Real-time Communication:** Chat with instructors, report issues, and receive notifications
- **Multi-Student Management:** Parents can manage multiple student profiles under one account
- **Subscription & Payment Management:** View subscriptions, manage renewals, and process payments via Geidea

The app follows a **clean, professional Arabic/English UI** with RTL/LTR support and is designed for both students and their supervising adults.

---

## 2. Features

### Core User Flows

#### 👤 Authentication
- Phone/Email-based registration and login
- Forgot password with OTP reset flow
- FCM token registration for push notifications
- Auto-logout on 401 responses

#### 🏠 Home Dashboard
- Current sessions (live or upcoming) with join functionality
- Upcoming lectures carousel
- Quick access to assignments and quizzes
- Library recommendations
- Notification center with real-time updates
- Program review status indicators

#### 📚 Programs
- Browse published programs with filtering
- View program details, sessions, assignments, content
- Subscribe to programs with payment plans
- Manage student assignments per program
- Rate and review programs
- Change instructor (if needed)
- Cancel sessions with reason selection

#### 📖 My Programs
- List of subscribed programs
- Session details and joining (with Zoom integration)
- Assignment details and file upload submission
- Quiz taking with scoring
- Lesson completion tracking
- Chapter content viewing
- Progress reports and feedback

#### 🎓 Library
- Explore library content categorized by type (Audios, Menus, Visuals, All Items)
- Filter items by tags/categories
- Add favorites, like items
- Create and manage custom favorite playlists
- Subscribe to library packages
- Audio playback with streaming

#### 💬 Chat System
- Direct messaging with instructors
- Send text, images, and files
- Chat listing sorted by latest activity
- Real-time message updates via Firebase notifications
- Report conversations if needed

#### 👥 Group Programs (One-to-Many)
- Create group orders for multiple students
- Assign students to program subscriptions
- Set weekly recurring appointment schedules
- Find and assign instructors
- Manage group sessions

#### 📅 Meetings
- View scheduled meetings
- Join meeting sessions

#### 🎯 Goals
- View program goals/chapters
- Track completion progress
- Access chapter lessons

#### 👤 My Account
- Profile management (view/edit)
- Add/remove children/students
- Subscription management (program & library)
- Coupon history & points balance
- Notifications preferences
- Privacy policy & terms
- Reports & complaints
- Logout & account deletion

---

## 3. Tech Stack

| Layer | Technologies |
|-------|--------------|
| **Framework** | Flutter 3.8+ |
| **Language** | Dart 3.8+ |
| **State Management** | flutter_bloc (Bloc/Cubit pattern) |
| **Dependency Injection** | get_it |
| **Networking** | dio (with interceptors, retry logic) |
| **Local Storage** | get_storage (key-value storage) |
| **State Persistence** | GetStorage for tokens, language, user data |
| **Firebase** | firebase_core, firebase_messaging, firebase_analytics, firebase_crashlytics, firebase_in_app_messaging |
| **Local Notifications** | flutter_local_notifications |
| **Payment Gateway** | Geidea Payment SDK (custom Flutter SDK integration) |
| **Audio** | flutter_sound, just_audio |
| **Image Picking** | image_picker, file_picker |
| **Charts** | syncfusion_flutter_charts |
| **UI Components** | flutter_screenutil (responsive sizing), flutter_svg (SVG icons), cached_network_image, shimmer, lottie animations |
| **Form Validation** | FormData with custom validation |
| **Internationalization** | flutter_localizations, intl |
| **Navigation** | Navigator 2.0 with custom router (onGenerateRoute) |
| **HTTP Inspector** | requests_inspector (debug mode only) |
| **Code Generation** | json_serializable, build_runner |

---

## 4. Architecture Overview

### Architectural Pattern: Clean Architecture + Repository Pattern + Bloc

```
lib/
├── core/                    # Core utilities & shared code
│   ├── exceptions/          # Custom exceptions (ServerException, etc.)
│   ├── failures/            # Domain failure classes
│   ├── network/             # Dio setup, endpoints, interceptors
│   ├── theme/               # Colors, text styles
│   ├── lang/                # Localization (Arabic & English)
│   ├── routes/              # Router, routes definitions, observers
│   ├── component/           # Reusable UI widgets
│   ├── service_locator/     # GetIt dependency injection setup
│   ├── fire_base_helper/    # Firebase initialization & notifications
│   ├── images/              # Auto-generated image constants
│   └── enums/               # Enums used across app
│
├── data/                    # Data layer
│   ├── data_source/         # RemoteDataSource (API calls)
│   ├── models/              # JSON serializable models (from API responses)
│   ├── repo/                # Repository implementation
│   └── entities/            # Domain entities (if different from models)
│
├── domain/                  # Domain layer
│   ├── base_repo/           # Abstract repository interface
│   ├── entities/            # Business entities
│   └── use_cases/           # All business logic use cases (~100+ files)
│
└── presentation/            # UI layer
    ├── controller/          # Bloc/Cubit state management
    │   ├── auth/
    │   ├── home_controller/
    │   ├── my_programs/
    │   ├── library_controller/
    │   ├── chats/
    │   ├── lecture/
    │   ├── layout/
    │   ├── language/
    │   └── ... (many more feature cubits)
    │
    └── view/                # UI screens & widgets
        ├── auth/
        ├── layout/
        ├── home_page/
        ├── my_programs/
        ├── library/
        ├── chat/
        ├── lectures/
        ├── goals_view/
        ├── my_account/
        └── ... (many more screens)
```

### Design Patterns Used

- **Repository Pattern:** Data access is abstracted through repositories
- **BLoC/Cubit Pattern:** UI state managed via Cubits (simplified Bloc without events)
- **Dependency Injection:** GetIt service locator for decoupled dependencies
- **Use Case Pattern:** Each business operation is a separate use case
- **Factory Pattern:** RemoteDataSource registered as singleton
- **Singleton Pattern:** NetworkCall, NotificationService, ServiceLocator
- **Observer Pattern:** RouteObserver for tracking navigation events
- **Strategy Pattern:** Different payment strategies, navigation handlers

---

## 5. Project Structure

### `lib/core/` - Core Infrastructure

| Folder/File | Purpose |
|-------------|---------|
| `network/` | Dio HTTP client, interceptors (retry, auth), endpoint definitions |
| `exceptions.dart` | Custom exceptions (ServerException, CacheException) |
| `failure.dart` | Domain failure types |
| `routes/` | `router.dart` (route generation), `paths.dart` (route name constants), `route_observer.dart` |
| `theme/` | Color palette (`main_colors.dart`), text styles (`styles.dart`) |
| `lang/` | Localization - `app_localizations.dart` (abstract), `_en.dart`, `_ar.dart` (generated) |
| `service_locator/` | GetIt initialization - registers all dependencies |
| `fire_base_helper/` | Firebase setup, FCM token handling, notification navigation |
| `component/` | 80+ reusable widgets (custom buttons, fields, loaders, dialogs, etc.) |
| `helper_methods.dart` | Extension methods, utilities |
| `enums/` | App-wide enums (gender, session states, message types, etc.) |

### `lib/data/` - Data Layer

| Folder/File | Purpose |
|-------------|---------|
| `data_source/remote_data_source.dart` | All API endpoints implementation (~1400 lines) |
| `models/` | JSON-parsed models for every API response (auto-generated `.g.dart` files) |
| `repo/repo.dart` | Repository implementation - bridges data source & domain |
| `entities/` | Optional domain entities (sometimes same as models) |

### `lib/domain/` - Domain Layer

| Folder/File | Purpose |
|-------------|---------|
| `base_repo/base_repo.dart` | Abstract repository interface |
| `use_cases/` | ~90+ use case files, each with a single `call()` method |
| `entities/` | Pure Dart business objects (no JSON logic) |

### `lib/presentation/` - Presentation Layer

| Folder/File | Purpose |
|-------------|---------|
| `controller/` | Cubits (~40+ files) - each manages state for a feature |
| `view/` | Screens & widgets organized by feature |
| `app.dart` | Root widget - MultiBlocProvider setup, MaterialApp config |
| `main.dart` | App entry point - Firebase init, service locator, orientation, crash reporting |

---

## 6. Setup & Installation

### Prerequisites

- **Flutter SDK**: Version 3.8.0 or higher
- **Dart SDK**: Comes with Flutter
- **IDE**: VS Code, Android Studio, or IntelliJ IDEA with Flutter plugin
- **Device/Emulator**: Android/iOS device or emulator/simulator

### Step-by-Step Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/yourusername/std_eazifly.git
   cd std_eazifly
   ```

2. **Install Flutter dependencies**

   ```bash
   flutter pub get
   ```

3. **Generate code (JSON serialization, etc.)**

   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

   This generates `.g.dart` files for all models.

4. **Configure Firebase (Required)**

   - Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   - Add Android & iOS apps to your Firebase project
   - Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
   - Place them in:
     - Android: `android/app/google-services.json`
     - iOS: `ios/Runner/GoogleService-Info.plist`
   - The project uses `firebase_options.dart` (auto-generated by FlutterFire CLI). If missing:
     ```bash
     flutterfire configure
     ```

5. **Configure API Base URL**

   - Edit `lib/core/network/api_constances.dart`:
     ```dart
     static const String baseUrl = "https://api.hodaelnas.online/api";
     ```
   - Update to match your backend environment (dev/staging/prod)

6. **Geidea Payment Gateway (Optional)**

   - Geidea SDK is fetched from GitHub: `https://github.com/ahmed30238/Flutter-SDK`
   - Ensure the SDK is accessible or replace with your own payment integration
   - Configure Geidea keys via `GeideaKeys` enum in `lib/core/enums/geidea_keys.dart`

7. **Run the app**

   ```bash
   flutter run
   ```

   Or from IDE: Click "Run" button.

### Build for Production

**Android APK:**
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

**iOS:**
```bash
flutter build ios --release
```
Requires Xcode and CocoaPods.

---

## 7. Environment Configuration

### API Configuration

- **Base URL:** `https://api.hodaelnas.online/api/user/` (see `lib/core/network/api_constances.dart`)
- Available environments:
  - Production: `https://api.hodaelnas.online/api`
  - Alternative staging: `https://hudaelnas.eazifly.com/api`
- Endpoints defined in `lib/core/network/end_points.dart` as static strings

### Firebase Configuration

- Initialized in `lib/core/fire_base_helper/init.dart`
- Services enabled:
  - Cloud Messaging (FCM) - for push notifications
  - Analytics - for tracking user behavior
  - Crashlytics - for error reporting
  - In-App Messaging (optional)

### Localization

- **Supported locales:** Arabic (`ar`), English (`en`)
- Files: `lib/core/lang/app_localizations_ar.dart`, `app_localizations_en.dart`
- Default language: Arabic (stored in GetStorage)

### Storage Keys (GetStorage)

Defined in `lib/core/enums/storage_enum.dart`:
- `fcmToken` - FCM token for notifications
- `token` - User auth token
- `lang` - Current language code (`ar`/`en`)
- Other user preferences...

---

## 8. State Management

### Bloc/Cubit Pattern (flutter_bloc)

The app uses **Cubits** (lighter-weight Blocs) for state management. Each feature has its own Cubit and State.

#### Cubit Locations

`lib/presentation/controller/` contains all Cubits:

| Cubit | Purpose | States |
|-------|---------|--------|
| `AppLanguageCubit` | App language switching | `ApplanuageState` (initial, current) |
| `LayoutCubit` | Bottom navigation bar index & screens | `LayoutState` |
| `LoginCubit` | User login | `LoginState` (initial, loading, success, error) |
| `RegisterCubit` | User registration | `RegisterState` |
| `HomeCubit` | Home dashboard data (sessions, assignments, quizzes, library) | `HomeState` |
| `MyProgramsCubit` | Subscribed programs list & session joining | `MyProgramsState` |
| `LectureCubit` | Program lecture details, assignments, quizzes, content | `LectureState` |
| `ChatsCubit` | Chat list & messages | `ChatsState` |
| `LibraryCubit` | Library categories, items, favorites | `LibraryState` |
| `PaymentCubit` | Payment method selection & processing | `PaymentState` |
| `ProgramsUnderReviewCubit` | Pending subscription orders | `ProgramsUnderReviewState` |
| `HomeNotificationCubit` | Notifications list & read status | `HomeNotificationState` |
| `SubscriptionManagementCubit` | Manage subscriptions (cancel, renew, upgrade) | `SubscriptionManagementState` |
| `CancelSessionCubit` | Cancel session with reason & reschedule | `CancelSessionState` |
| `ChangelecturerCubit` | Change instructor flow | `ChangelecturerState` |
| `ChildrenCubit` | Manage student profiles | `ChildrenState` |
| `AccountdataCubit` | User profile update & logout | `AccountdataState` |
| `GoalDetailsCubit` | Goal progress tracking | `GoalDetailsState` |
| `MeetingCubit` | Meetings list & joining | `MeetingState` |
| `LectureQuizCubit` | Quiz taking & submission | `LectureQuizState` |
| `ProgramDetailsCubit` | Program details & plan filtering | `ProgramDetailsState` |
| `ProgramSubscriptionPlanCubit` | Subscription & payment flow | `ProgramSubscriptionPlanState` |
| `AddToLibraryPackageDetailsCubit` | Library subscription flow | `AddToLibraryPackageDetailsState` |
| `...` | +20 more feature-specific Cubits | Various |

#### State Structure

Each Cubit defines:
- **Initial state** (`initial()`)
- **Loading state** (`loading()`)
- **Success state** (`loaded(data)`)
- **Error state** (`error(message)`)

Example from `lib/presentation/controller/home_controller/home_state.dart`:
```dart
sealed class HomeState {}
class HomeInitial extends HomeState {}
class HomeLoading extends HomeState {}
class HomeLoaded extends HomeState { /* data fields */ }
class HomeError extends HomeState { final String message; }
```

### State Lifecycle

1. **UI dispatches event** -> `cubit.method()`
2. **Cubit emits Loading** -> UI shows loader
3. **Cubit calls use case** -> Repository -> DataSource
4. **Cubit emits Success/Error** -> UI updates accordingly

---

## 9. API Integration

### Network Layer

- **HTTP Client:** Dio singleton (`lib/core/network/networkcall.dart`)
- **Base URL:** Configured in `ApiConstance.apiUrl`
- **Authentication:** Bearer token injected automatically from memory (`TokenUtil`)
- **Headers:**
  - `Authorization: Bearer {token}`
  - `Accept: application/json`
  - `Content-Type: application/json` (or multipart for file uploads)
  - `Accept-Language: ar` or `en` (from GetStorage)

### Request Flow

```
UI (Cubit) 
  → Use Case 
    → Repository 
      → BaseRemoteDataSource (abstract)
        → RemoteDataSource (implementation)
          → NetworkCall (Dio)
            → HTTP Request
```

### Error Handling

- **HTTP 200:** Returns data (inner status checked in `handleResponse`)
- **HTTP 401:** Auto-logout via `TokenUtil.clearToken()`, navigate to login
- **HTTP 422:** Validation errors (e.g., coupon invalid, missing fields)
- **Other errors:** Wrapped in `ServerException` → `ServerFailure` → UI error state
- **Network errors:** DioException caught, returned as failure

### Retry Mechanism

`lib/core/network/dio_interceptors/retry_interceptor.dart`:
- Retries failed requests up to 5 times
- Exponential backoff (1s → 5s max delay)
- Only retries on network errors (not 4xx/5xx)

### Request Inspector

`RequestsInspectorInterceptor` (from `requests_inspector` package) logs all HTTP requests in debug mode. Enabled only in `kDebugMode`.

---

## 10. Localization

### Supported Languages

- **Arabic (ar)** - RTL layout, primary language
- **English (en)** - LTR layout

### How It Works

1. **Setup:** `pubspec.yaml` includes `flutter_localizations` & `intl`
2. **Delegate:** `AppLocalizations.delegate` in `MaterialApp`
3. **Files:**
   - `app_localizations.dart` - abstract class with getters
   - `app_localizations_ar.dart` - Arabic strings (generated)
   - `app_localizations_en.dart` - English strings (generated)
4. **Access strings:**
   ```dart
   AppLocalizations.of(context)!.helloWorld
   ```

### Adding New Strings

1. Add getter to `lib/core/lang/app_localizations.dart`:
   ```dart
   String get myNewString;
   ```
2. Regenerate localization files:
   ```bash
   flutter gen-l10n
   ```
3. Fill in translations in generated `_ar.dart` and `_en.dart` files (avoid editing the abstract file directly after generation).

### RTL Support

- `MaterialApp` locale set from `AppLanguageCubit`
- Text direction auto-flips based on locale
- SVG icons &布局 should be RTL-aware

---

## 11. Assets Handling

### Asset Types

- **Icons:** SVG files in `assets/icons/`, `assets/bottom_nav_bar_icons/`
- **Images:** PNG/JPEG in `assets/images/` (app logo, placeholders, onboarding images)
- **JSON:** Configuration/data files in `assets/json/`
- **Animations:** Lottie JSON files (referenced in code)

### Asset Declaration

`pubspec.yaml` includes:
```yaml
flutter:
  assets:
    - assets/icons/
    - assets/bottom_nav_bar_icons/
    - assets/json/
    - assets/images/
```

### Image Constants (Auto-Generated)

`lib/core/images/my_images.dart` is auto-generated by `flutter_assets` package. Access images via:
```dart
MyImages.assetsImagesAppLogo
```

### Lottie Animations

Used for empty states, loaders. Dependency: `lottie` package. JSON files are bundled as assets.

---

## 12. Known Issues / Limitations

### Current Constraints

1. **API Base URL Hardcoding**: Base URL is compiled in `ApiConstance.dart`. Multiple environments require manual switching or build flavors.
2. **Geidea SDK**: Fetched from GitHub; if repo becomes private/removed, payment integration breaks.
3. **Token Management**: Token stored in memory + GetStorage; no automatic refresh implementation (re-login required on expiry).
4. **Image Uploads**: Large file uploads may timeout; no progress indicator or retry on failure.
5. **Notifications**: FCM requires physical device for full testing; emulator simulators have limited support.
6. **RTL Layouts**: Some screens may have minor alignment issues in RTL; requires thorough QA.
7. **Audio Playback**: Uses `flutter_sound` and `just_audio`; background playback may need additional configuration.
8. **Shorebird Code Push**: Configured but not actively used; requires proper setup for OTA updates.
9. **Production Build Flags**: `kDebugMode` checks should be stripped for release builds.
10. **JSON Serialization**: Heavy use of code generation; stale `.g.dart` files can cause runtime errors if models change without re-running build_runner.

### Edge Cases

- **No Internet:** Network errors shown as generic "error occurred" messages; could be more user-friendly.
- **Slow Responses:** Cubits don't implement timeout logic; can hang indefinitely.
- **File Uploads:** No size validation before upload; may cause OOM on low-end devices.
- **Session Joining:** Multiple rapid join attempts can create duplicate sessions.
- **Chat Pagination:** Offset-based; could miss messages during infinite scroll if new messages arrive.

---

## 13. Future Improvements

### Scalability & Architecture

- **Implement build flavors** (dev, staging, prod) with separate API URLs & Firebase projects
- **Add refresh token mechanism** to keep users logged in without re-authentication
- **Implement paging library** for infinite lists (e.g., messages, library items) instead of offset
- **Add offline caching** via `dio` interceptors or `hive`/`sqflite` for frequently accessed data
- **Move to Freezed** for union types & pattern matching on states instead of manual `when` methods

### Features

- **Video playback** integration for recorded lectures
- **Push notification channels** for category-specific opt-in/out
- **Deep linking** for shared content (e.g., open specific program from URL)
- **Social login** (Google, Apple) alongside phone/email
- **Multi-language expansion** beyond Arabic/English
- **Parental controls** for child account management
- **Referral program** integration
- **In-app purchases** as alternative to Geidea
- **Analytics dashboard** for instructors/admins

### Code Quality

- **Add comprehensive unit tests** (currently minimal)
- **Add widget tests** for critical screens
- **Integration tests** for end-to-end flows
- **Static analysis enforcement** ( stricter `analysis_options.yaml`)
- **Dependency updates CI** to keep packages current
- **Error boundary** widgets for graceful crash handling

---

## 14. Contributing Guidelines

We welcome contributions! Please follow these steps:

1. **Fork the repository** and create a feature branch:
   ```bash
   git checkout -b feature/your-feature-name
   ```

2. **Follow the architecture:**
   - New screens → Add to `presentation/view/` with corresponding Cubit
   - New API endpoints → Add to `RemoteDataSource`, model, repository method, use case, then Cubit
   - New UI components → Add to `core/component/` if reusable

3. **Write clean, documented code:**
   - Use meaningful variable/function names
   - Add doc comments to public methods
   - Keep methods short & single-purpose

4. **Update localization strings** in `app_localizations.dart` if adding UI text

5. **Regenerate code after model changes:**
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

6. **Test your changes** on both Android & iOS simulators/emulators

7. **Submit a Pull Request** with clear description of changes & screenshots if UI-related

### Code Review Process

- PRs require at least one review approval
- CI checks (lint, analyze, test) must pass
- Ensure no sensitive data (API keys, certificates) in code
- Keep commits atomic & messages descriptive

---

## 15. Code Guidelines

### Naming Conventions

| Entity | Convention | Example |
|--------|------------|---------|
| **Files** | `snake_case.dart` | `home_cubit.dart` |
| **Classes** | `PascalCase` | `HomeCubit`, `LoginState` |
| **Methods** | `camelCase` | `getUserProfile()` |
| **Variables** | `camelCase` | `userName`, `isLoading` |
| **Constants** | `lowerCase` with `const` | `static const apiUrl` |
| **Enums** | `PascalCase` values | `Gender.male`, `SessionStatus.pending` |
| **Imports** | `package:path/file.dart` order: Dart → Flutter → third-party → local | Group with blank lines |

### File Structure Order (within a file)

1. `import`s (sorted as above)
2. `part` declarations (if any)
3. `export` statements
4. Constants / configs
5. Class/function definitions

### State Management Best Practices

- **Cubits should be thin:** Business logic lives in **Use Cases** or **Repository**
- **States are immutable:** Use `copyWith` pattern for data classes, or `freezed` package for union types
- **Expose only necessary data:** Don't put entire API response in state; map to UI models
- **Error handling:** Always catch exceptions in Cubit & emit error state with user-friendly message

### Network Layer Best Practices

- **All requests async** → `await` properly
- **Token injection** → Via `NetworkCall` automatically; don't manually add Authorization header
- **Multipart requests** → Use `FormData` for file uploads; set `isMultipart: true`
- **Response validation** → Check status code 200 + inner `status` field if API returns wrapper object

### Repository Pattern

- **Repository implements abstract interface** (`BaseRepository`)
- **All methods return `Either<Failure, T>`** using `dartz` for functional error handling
- **Never throw exceptions directly** → Wrap in `Left(ServerFailure(...))`

### Use Case Pattern

- **Single responsibility:** One use case = one business operation
- **Parameters as simple classes:** Often `ToJson` classes or primitive types
- **Return types:** Either domain entity or model (depending on mapping strategy)
- **No UI logic:** Use cases have no reference to Flutter framework

---

## 16. Contact / Maintainer

**Project Maintainer:**  
[Your Name/Team Name]  
📧 Email: [your.email@example.com](mailto:your.email@example.com)  
🔗 GitHub: [@yourusername](https://github.com/yourusername)  
🏢 Organization: Eazifly (هذا للناس)

**Technical Lead:**  
Ahmed Elnas - [Mallahsoft](https://github.com/ahmed30238)

**For support & inquiries:**  
- 📞 WhatsApp: +20 100 000 0000
- 🌐 Website: [https://eazifly.com](https://eazifly.com)
- 💬 Telegram: [@eazifly_support](https://t.me/eazifly_support)

---

## 📱 Quick Reference

### Key Routes (from `lib/core/routes/paths.dart`)

| Route | Path | Description |
|-------|------|-------------|
| Splash | `/splash` | Initial screen - checks auth state |
| Login | `/login` | User login |
| Register | `/register` | User registration |
| Forgot Password | `/forgot-password` | Reset password request |
| Layout | `/layout` | Main app with bottom navigation |
| Home | (within layout) | Dashboard |
| My Programs | (within layout) | Subscribed programs |
| Library | (within layout) | Content library |
| Chats | (within layout) | Messages |
| My Account | (within layout) | Profile & settings |
| Program Details | `/program-details/:id` | Program info & subscribe |
| Lecture | `/lecture/:programId` | Session screen |
| Assignment Details | `/assignment/:id` | View & submit assignment |
| Quiz Details | `/quiz/:id` | Take quiz |

### Color Scheme (Default)

| Role | Color (Hex) |
|------|-------------|
| Primary | `#84A63D` (olive green) |
| Secondary | `#305157` (dark teal) |
| Accent | `#A4C94F` (light green) |
| Background | `#FAFCF8` (off-white) |
| Surface | `#FFFFFF` (white) |
| Error | `#B91C1C` |
| Success | `#17B889` |

Colors are customizable at runtime via `MainColors.updateUserColors()`.

---

## 📄 License

This project is proprietary and confidential. All rights reserved by Eazifly / Hoda Elnas.

---

## 🚀 Getting Help

- **Documentation:** Internal wiki @ `https://github.com/yourusername/std_eazifly/wiki`
- **Issues:** Report bugs via GitHub Issues (include Flutter version, device, steps to reproduce)
- **Discussions:** Join GitHub Discussions for questions & feature proposals

---

**Last Updated:** April 2026 | **Version:** 1.1.2 (Build 11)
