# AI Agent Instructions

This project uses a structured rules system.

## Rules

All coding rules are located in **`.agent/rules/`**.  
Every agent **must read and follow all rules** in that directory before generating any code.

| Rule File | What it covers |
|---|---|
| [`flutter.md`](.agent/rules/flutter.md) | FVM, state management, widgets, naming, packages, flavors, network handler, upgrader |
| [`architecture.md`](.agent/rules/architecture.md) | Clean Architecture, feature-first structure, asset constants |
| [`api.md`](.agent/rules/api.md) | Dio, repository pattern, interceptors, error handling |
| [`environment.md`](.agent/rules/environment.md) | envied, .env files, flavor-based env config |
| [`ui.md`](.agent/rules/ui.md) | Material 3, theming, responsiveness, reusable widgets |
| [`assets.md`](.agent/rules/assets.md) | Asset const files for images, icons, animations |

## Core Principles

1. Follow Clean Architecture — never reverse the dependency direction.
2. Keep UI and business logic strictly separate.
3. Avoid duplicate code.
4. Prefer immutable models (`freezed`).
5. Always follow existing project patterns before creating new ones.

## Project Structure

```
lib/
├── core/
├── features/
├── common/
├── l10n/
└── main.dart
```
