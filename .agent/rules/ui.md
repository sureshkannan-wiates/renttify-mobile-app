---
trigger: always_on
---

# UI Rules

## Design Language

- Material 3
- Responsive layouts
- Support both light and dark mode

## Responsiveness

- Use context extensions for responsiveness (e.g., `context.screenWidth`, `context.screenHeight`) — do **not** hardcode sizes everywhere.
- Prefer flexible layout widgets: `Flex`, `Expanded`, `Wrap`, `FractionallySizedBox`.
- Use `TextScaler` / wrapping-aware text — avoid fixed-height text containers.

## Theming

- Use **theme extensions** for custom design tokens.
- Centralize all colors in `AppColors` — never hardcode colors inline.
- Centralize all text styles in `AppTextTheme` — never hardcode `TextStyle` inline.
- Centralize all spacing/radius values in `AppSpacing` / `AppRadius` — never hardcode magic numbers.

## Reusable Widgets

Always create and use shared widgets from `common/widgets/` rather than duplicating UI code:

- `PrimaryButton` — main CTA button with loading state
- `AsyncButton` — button that handles async operations with built-in loader
- `CustomTextFieldWidget` — styled text input with validation support
- `UserAvatar` — displays a user's profile picture with fallback initials
- `EmptyStateWidget` — shown when lists/screens have no data
- `ErrorStateWidget` — shown on error with retry action
- `LoadingWidget` — consistent loading indicator

## Text Fields & Keyboard Handling

- **Keyboard Dismissal (Tap Outside)**: Wrap pages or main content areas with a `GestureDetector` that unfocuses active nodes on tap: `onTap: () => FocusManager.instance.primaryFocus?.unfocus()`.
- **Keyboard Obstruction (Slide/Scroll)**: Ensure text fields are not covered by the keyboard by setting `resizeToAvoidBottomInset: true` on `Scaffold` and wrapping layout inputs in a scrollable widget (e.g., `SingleChildScrollView`).

## Layout & Safe Areas

- **System Bars Space**: Always use `SafeArea` (or proper spacing/insets) to ensure the UI does not overlap with the top status bar or bottom system navigation bars.
- **Dynamic Insets**: Use `MediaQuery.of(context).viewPadding` or `SafeArea` to respect system boundaries and prevent visual clipping.

## Rules

- Never return a widget from a method — always define a dedicated widget class.
- Keep widget files under **300 lines**.
- Use `const` constructors wherever possible.
- All interactive elements must have unique, descriptive IDs/keys where needed for testing.
