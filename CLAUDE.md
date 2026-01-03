# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Veagle is a Flutter mobile application (iOS/Android) for video sharing and social interaction. The app uses clean architecture with feature-based modular structure, Riverpod for state management, auto_route for navigation, and GetIt for dependency injection.

## Essential Commands

### Code Generation
```bash
# Run build_runner for auto_route, freezed, and json_serializable
dart run build_runner build --delete-conflicting-outputs

# Watch mode for continuous generation during development
dart run build_runner watch --delete-conflicting-outputs

# Generate localization keys
flutter pub run easy_localization:generate -S ./assets/translations -f keys -o locale_keys.g.dart
```

### Building & Running
```bash
# Run in debug mode
flutter run

# Build iOS release
flutter build ios --release

# Build Android release (APK)
flutter build apk --release

# Build Android release (App Bundle)
flutter build appbundle --release
```

### Testing & Analysis
```bash
# Run linter
flutter analyze

# Run tests
flutter test
```

### Icons & Splash Screen
```bash
# Generate app launcher icons
dart run flutter_launcher_icons

# Generate native splash screen
flutter pub run flutter_native_splash:create
```

## Architecture

### Three-Layer Clean Architecture

**Presentation Layer** (`lib/presentation/`)
- Feature-based screens (auth, main tabs: library/friends/notifications/profile)
- Each screen follows the pattern: Screen (ConsumerStatefulWidget) → ViewModel (StateNotifier) → State (Freezed)
- State management: flutter_riverpod with `StateNotifierProvider.autoDispose`
- ViewModels extend `StateNotifier<T>` and use `ResponseHandler` mixin for error handling

**Data Layer** (`lib/data/`)
- `remote/`: API repositories (interfaces + implementations) and services
- `local/`: Local storage via SharedPreferences
- `utils/`: NetworkManager (Dio wrapper), ApiResponse, NetworkRequest, error handling
- Repository pattern with interface abstraction (e.g., `IAuthRepository` → `AuthRepository`)

**Utilities** (`lib/utils/`)
- Navigation (auto_route configuration)
- Dependency injection (GetIt service locator)
- UI components and theme
- Localization, logging, extensions

### State Management Pattern

Every screen follows this structure:

1. **State class** (Freezed immutable):
```dart
@freezed
class LoginState with _$LoginState {
  const factory LoginState({
    @Default(false) bool isLoading,
    // ... other state fields
  }) = _LoginState;
}
```

2. **ViewModel** (StateNotifier with provider):
```dart
final loginViewModelProvider = StateNotifierProvider.autoDispose<LoginViewModel, LoginState>((ref) {
  return LoginViewModel(authRepository: getIt.get());
});

class LoginViewModel extends StateNotifier<LoginState> with ResponseHandler {
  // State updates: state = state.copyWith(...)
}
```

3. **Screen** (ConsumerStatefulWidget):
```dart
class LoginScreen extends ConsumerStatefulWidget {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginViewModelProvider);
    final viewModel = ref.read(loginViewModelProvider.notifier);
  }
}
```

### Dependency Injection

- Service locator pattern using GetIt
- Initialization in `lib/di/service_locator.dart` via `ServiceLocator.init()`
- Called from `AppInitialization.initializeApp()` before app startup
- All services registered as lazy singletons: `getIt.registerLazySingleton<T>(() => Implementation())`
- Access pattern: `final repo = getIt.get<IAuthRepository>()` or type-inferred in providers

### Navigation

- auto_route for declarative, type-safe routing
- Router defined in `lib/utils/navigation/app_router/app_router.dart`
- Generated file: `app_router.gr.dart` (do not edit manually)
- Global router instance: `appRouter` (used in MaterialApp.router)
- Navigation: `appRouter.navigate(RouteClass())`, `appRouter.replace()`, `appRouter.push()`
- Route naming convention: Screen/Page classes → Route suffix

### API Layer

**Request Flow**: Screen → ViewModel → Repository → Service → NetworkManager → Dio

- Base URL: `https://api.veagle.sa/api/v1/`
- NetworkManager wraps Dio with logging interceptors
- Services extend BaseService for header management (auth token, language)
- All API responses wrapped in `ApiResponse<T>` with success/message/meta/data
- Error handling: ApiError exceptions caught by ResponseHandler mixin
- 401 responses trigger automatic logout and navigation to auth screen

### Code Generation Files

Generated files (DO NOT edit manually):
- `*.freezed.dart` - Freezed data classes
- `*.g.dart` - JSON serialization
- `app_router.gr.dart` - Router configuration
- `locale_keys.g.dart` - Localization keys

After modifying source files with `@freezed`, `@JsonSerializable`, or `@AutoRouterConfig`, run:
```bash
dart run build_runner build --delete-conflicting-outputs
```

## Key Features

**Authentication**: Phone/password login, signup, forgot password flow

**Main Tabs**:
- Library: My videos + videos shared with me (paginated)
- Friends: Friend list, search, send/block requests
- Notifications: Push notification center with badge management
- Profile: User settings, language selection, profile picture update, account deletion

**Chat**: Integrated via Get Stream Chat SDK (`stream_chat_flutter`)

**Video Player**: Uses media_kit for video playback (portrait-only screen)

**Localization**: English/Arabic via easy_localization with RTL support

## Development Patterns

### Adding a New Screen

1. Create feature folder in `lib/presentation/`
2. Create state class with `@freezed` annotation
3. Create ViewModel extending `StateNotifier<YourState>` with `ResponseHandler` mixin
4. Create StateNotifierProvider.autoDispose
5. Create Screen extending `ConsumerStatefulWidget`
6. Add route to `app_router.dart`
7. Run code generation: `dart run build_runner build --delete-conflicting-outputs`

### Adding a New API Endpoint

1. Create service class in `lib/data/remote/` extending `BaseService`
2. Implement method returning `Future<YourModel>` using `NetworkRequest`
3. Add method to repository interface in `lib/data/remote/repositories/`
4. Implement in repository class, returning `Future<ApiResponse<YourModel>>`
5. Register in `service_locator.dart` if new repository
6. Create model with `@freezed` and `@JsonSerializable` annotations
7. Run code generation

### Error Handling

ViewModels use `ResponseHandler` mixin providing `safeResponse()`:
```dart
await safeResponse(
  action: () => repository.someMethod(),
  onSuccess: (response) {
    // Handle success
  },
  onError: (errorMessage) {
    // Handle error (shows toast by default)
  },
);
```

### Custom UI Components

Reusable components in `lib/utils/ui/components/`:
- VeagleSolidButton, VeagleOutlinedButton, VeagleTextButton
- VeagleTextField (with validation)
- VeagleAppBar
- VeagleImage (with caching)

Use these instead of creating custom buttons/fields for consistency.

### Theming

- Colors: `AppColors.accentPrimary`, `AppColors.textSecondary`, etc.
- Typography: `AppTheme.dmSansBold()`, `AppTheme.dmSansRegular()`, etc.
- Custom fonts: DMSans (weights: 400, 500, 700), TestFinancierDisplay, CoolveticaCond

## Localization

- Translation files: `assets/translations/en.json`, `assets/translations/ar.json`
- Type-safe keys: `LocaleKeys.key_name.tr()`
- Change language: Update context locale and call `updateDeviceLanguage()` API
- After modifying translations, regenerate keys with:
```bash
flutter pub run easy_localization:generate -S ./assets/translations -f keys -o locale_keys.g.dart
```

## App Initialization

`AppInitialization.initializeApp()` runs before app starts:
1. Flutter bindings
2. MediaKit initialization
3. EasyLocalization
4. Dependency injection (ServiceLocator)
5. Firebase initialization
6. Push/local notifications setup
7. Badge count reset
8. Debug print suppression in release mode

## Platform-Specific Notes

- App is locked to portrait orientation (enforced in main.dart)
- Firebase configuration auto-selected per platform via `firebase_options.dart`
- iOS: Uses Pods for dependency management
- Android: Build configuration in `android/app/build.gradle`

## Testing Strategy

- Unit tests in `test/` directory
- Run with `flutter test`
- Mock repositories using interfaces for testability
- StateNotifiers are testable independently of UI

## Important Conventions

- Always use `autoDispose` for StateNotifierProviders to prevent memory leaks
- Mutation via `state = state.copyWith(...)` in ViewModels
- All models must be immutable (Freezed)
- Repository methods return `ApiResponse<T>` for consistent error handling
- Use `ResponseHandler.safeResponse()` for all API calls in ViewModels
- Never edit generated files (*.freezed.dart, *.g.dart, *.gr.dart)
- Run code generation after modifying annotated classes
