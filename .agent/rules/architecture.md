---
trigger: always_on
---

# Architecture Rules

## Project Structure

Use **Feature-First Clean Architecture**.

```
lib/
├── core/           # App-wide utilities, theme, constants, extensions
├── features/       # One folder per app feature
├── common/         # Shared widgets and helpers used across features
├── l10n/           # Localization/translations
└── main.dart
```

## Feature Structure

Each feature folder must follow this layout:

```
features/
└── <feature_name>/
    ├── application/   # Use cases / app-level logic (orchestrates domain)
    ├── data/          # Data sources, models, repository implementations
    ├── domain/        # Entities, repository interfaces, failures
    └── presentation/  # Pages, widgets, controllers/notifiers
```

## Dependency Flow

```
Presentation
     ↓
Application
     ↓
  Domain
     ↓
   Data
```

- **Never** reverse this dependency direction.
- Domain must not import from data or presentation.
- Always follow existing project patterns before creating new ones.

## Core Principles

1. Follow Clean Architecture.
2. Keep UI and business logic strictly separate.
3. Avoid duplicate code — extract shared logic to `core/` or `common/`.
4. Prefer immutable models (use `freezed`).
5. Use feature-first folder structure.
6. Write reusable widgets.
7. Use proper error handling at every layer.

## Asset Folder Architecture

```
assets/
├── images/
│   ├── onboarding/
│   ├── auth/
│   ├── home/
│   └── common/
├── icons/
├── animations/
├── fonts/
├── audio/
├── videos/
└── json/
```

## Asset Constants (Const Files)

- **Never** use raw asset path strings inline in widgets.
- All asset paths must be declared as `static const String` fields in dedicated constant classes.
- One constant class per asset category:

```
core/
└── constants/
    ├── app_images.dart    # Images paths
    ├── app_icons.dart     # Icon paths
    ├── app_animations.dart # Animation (Lottie/Rive) paths
    └── app_fonts.dart     # Font family name constants
```

Example:

```dart
// core/constants/app_images.dart
class AppImages {
  AppImages._();

  static const String logo = 'assets/images/common/logo.png';
  static const String onboardingOne = 'assets/images/onboarding/onboarding_1.png';
}

// core/constants/app_icons.dart
class AppIcons {
  AppIcons._();

  static const String home = 'assets/icons/home.svg';
  static const String settings = 'assets/icons/settings.svg';
}
```

Usage in widgets:

```dart
// ✅ Correct
Image.asset(AppImages.logo)
SvgPicture.asset(AppIcons.home)

// ❌ Wrong
Image.asset('assets/images/common/logo.png')
```