---
trigger: always_on
---

# Flutter Rules

## Flutter Version Management (FVM)

- Always use **FVM** to manage Flutter versions.
- The project Flutter version is defined in `.fvmrc`.
- Run all Flutter/Dart commands prefixed with `fvm` (e.g., `fvm flutter run`, `fvm dart pub get`).
- Never use the system-level Flutter installation directly.
- To install the pinned version: `fvm install`.

## State Management

Use **Riverpod** with code generation.

Preferred:

- `@riverpod` annotation (`riverpod_generator`)
- `Notifier` / `_$Notifier`
- `AsyncNotifier` / `_$AsyncNotifier`

Avoid:

- Global variables
- Singleton state
- Deprecated `StateNotifier` / `Provider` without code generation

## Widgets

- Use `const` constructors wherever possible.
- Keep `build` methods small and focused.
- Extract reusable widgets into separate files.
- Keep widget files under **300 lines**.
- Never return a widget from a method; always create a dedicated widget class.
- Use `ConsumerStatefulWidget` / `ConsumerWidget` for state-aware widgets.

## Naming Conventions

Screens/Pages:
- Suffix with `Page` (e.g., `LoginPage`, `HomePage`, `ProfilePage`)

Widgets:
- Descriptive PascalCase (e.g., `PrimaryButton`, `UserAvatar`, `ItemTile`)

Controllers/State:
- Suffix with `State` or `Notifier` (e.g., `AuthState`, `ProfileNotifier`)

## Routing & Navigation

- Use **GoRouter** for all app navigation.
- Centralize route definitions in `core/router/app_router.dart`.
- Define the `GoRouter` instance inside a Riverpod provider (e.g., `@riverpod GoRouter appRouter(Ref ref)`) to enable dependency injection and dynamic redirection (e.g., redirecting based on authentication state).
- Use named routes with `goNamed` or `pushNamed` for navigation; avoid hardcoding path strings in UI components.
- Use `StatefulShellRoute` or `ShellRoute` for tab-based or nested navigation to preserve state.
- Define route paths and names as static constants in a centralized class.

## Dependencies

### Core Dependencies

| Package | Purpose |
|---|---|
| `flutter_riverpod` + `riverpod_annotation` | State management |
| `riverpod_generator` | Riverpod code generation |
| `go_router` | Navigation |
| `dio` | HTTP client |
| `freezed_annotation` | Immutable models |
| `json_annotation` | JSON serialization |
| `envied` | Secure environment variables |
| `flutter_secure_storage` | Secure token/key storage |
| `shared_preferences` | Non-sensitive local persistence |
| `upgrader` | In-app update prompts |
| `connectivity_plus` | Network connectivity detection |
| `firebase_core` | Firebase initialization |
| `get_it` | Service locator (if needed alongside Riverpod) |

### Dev Dependencies

| Package | Purpose |
|---|---|
| `build_runner` | Code generation runner |
| `riverpod_generator` | Generates Riverpod providers |
| `freezed` | Generates immutable model boilerplate |
| `json_serializable` | Generates JSON serialization code |
| `envied_generator` | Generates secure env classes |
| `flutter_lints` | Lint rules |
| `mocktail` | Mocking for unit tests |

### Dependency Rules

- Always pin major versions in `pubspec.yaml` (e.g., `^2.0.0`).
- Run `fvm dart pub get` after adding any package.
- Never add a package without checking its pub.dev score and maintenance status.
- Regenerate files after any model/provider change: `fvm dart run build_runner build --delete-conflicting-outputs`.

## Flavors

- Support three flavors: **dev**, **staging**, **prod**.
- Each flavor maps to its own `.env.*` file and Firebase config.
- Use `--dart-define` or a flavor-aware entry point (e.g., `main_dev.dart`, `main_staging.dart`, `main_prod.dart`) to switch configs.
- Never hardcode flavor-specific values; always read from the env layer.

## Secure Shared Preferences

- Use `flutter_secure_storage` for any **sensitive** data (tokens, keys, credentials).
- Use `shared_preferences` **only** for non-sensitive data (theme, language preference, onboarding flags).
- Wrap both behind a repository/service abstraction — never call them directly from UI or Notifiers.
- Example abstraction: `LocalStorageService` (interface) → `SecureLocalStorageImpl` / `PrefsLocalStorageImpl`.

## Network Handler

- Centralize all HTTP logic using **Dio** with a custom `DioClient` wrapper.
- Attach interceptors for:
  - Auth token injection (request interceptor)
  - Token refresh on 401 (response interceptor)
  - Global error handling and logging
- Use `connectivity_plus` to detect offline state before making requests; show user-friendly messages.
- All network errors must be caught and mapped to domain-level failures (never expose raw `DioException` to the UI).

## In-App Update (Upgrader)

- Integrate `upgrader` in the root widget to prompt users when a new version is available.
- Configure minimum version and update dialogs per flavor (skip in dev).
- Never block the app on update; always allow dismissal unless a critical update is forced.

## Error Handling

- Use sealed classes / `Either` / custom `Result` wrappers for error propagation.
- Never let raw exceptions bubble up to the UI layer.
- Always distinguish between network errors, server errors, and local errors.