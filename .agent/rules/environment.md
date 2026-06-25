---
trigger: always_on
---

# Environment Variables Rules

Use the `envied` package for safe and secure environment variables in Flutter.

## Files

| File | Purpose | Commit to git? |
|---|---|---|
| `.env.dev` | Development variables | ❌ Never |
| `.env.staging` | Staging variables | ❌ Never |
| `.env.prod` | Production variables | ❌ Never |
| `.env.example` | Template showing required keys | ✅ Yes |

## Security

- **Never** commit `.env.dev`, `.env.staging`, or `.env.prod` to source control.
- Ensure all real `.env.*` files are listed in `.gitignore`.
- Use the `@Envied` annotation with `obfuscate: true` to obfuscate keys in the compiled binary.

## Implementation Pattern

1. Create one `Env` class per flavor using `@Envied` (e.g., `EnvDev`, `EnvStaging`, `EnvProd`).
2. Each class points to its corresponding `.env.*` file via the `path` parameter.
3. Run `fvm dart run build_runner build --delete-conflicting-outputs` to generate the env files.
4. Access variables only through the generated classes — never read `.env` files manually at runtime.

## Example

```dart
// core/env/env_dev.dart
@Envied(path: '.env.dev', obfuscate: true)
abstract class EnvDev {
  @EnviedField(varName: 'BASE_URL')
  static final String baseUrl = _EnvDev.baseUrl;

  @EnviedField(varName: 'API_KEY')
  static final String apiKey = _EnvDev.apiKey;
}
```
