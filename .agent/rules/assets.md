---
trigger: always_on
---

# Asset Constants Rules

## Rule: No Inline Asset Path Strings

Never use raw asset path strings directly inside widgets or anywhere in the codebase.  
All asset paths must be declared as `static const String` fields in dedicated constant classes under `core/constants/`.

## Constant Files

| File | Contains |
|---|---|
| `core/constants/app_images.dart` | All image asset paths |
| `core/constants/app_icons.dart` | All icon asset paths (SVG, PNG icons) |
| `core/constants/app_animations.dart` | All animation asset paths (Lottie, Rive) |
| `core/constants/app_fonts.dart` | Font family name constants |

## Naming Convention

- Use `lowerCamelCase` for constant field names.
- Group paths by subfolder using comments.

## Examples

```dart
// core/constants/app_images.dart
class AppImages {
  AppImages._();

  // Onboarding
  static const String onboardingOne = 'assets/images/onboarding/onboarding_1.png';
  static const String onboardingTwo = 'assets/images/onboarding/onboarding_2.png';

  // Common
  static const String logo = 'assets/images/common/logo.png';
  static const String placeholder = 'assets/images/common/placeholder.png';
}
```

```dart
// core/constants/app_icons.dart
class AppIcons {
  AppIcons._();

  static const String home = 'assets/icons/home.svg';
  static const String back = 'assets/icons/back.svg';
  static const String settings = 'assets/icons/settings.svg';
  static const String profile = 'assets/icons/profile.svg';
}
```

```dart
// core/constants/app_animations.dart
class AppAnimations {
  AppAnimations._();

  static const String loading = 'assets/animations/loading.json';
  static const String success = 'assets/animations/success.json';
  static const String empty = 'assets/animations/empty.json';
}
```

```dart
// core/constants/app_fonts.dart
class AppFonts {
  AppFonts._();

  static const String primary = 'Inter';
  static const String secondary = 'Outfit';
}
```

## Usage

```dart
// ✅ Correct
Image.asset(AppImages.logo)
SvgPicture.asset(AppIcons.home)
Lottie.asset(AppAnimations.loading)

// ❌ Wrong — never do this
Image.asset('assets/images/common/logo.png')
SvgPicture.asset('assets/icons/home.svg')
```

## When Adding a New Asset

1. Add the file to the correct `assets/` subfolder.
2. Register it in `pubspec.yaml` under `flutter: assets:`.
3. Add a `static const String` entry to the corresponding constant class.
4. Reference it via the constant class — never inline the path.
