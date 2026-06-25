---
trigger: always_on
---

# API Rules

## HTTP Client

Use **Dio** as the HTTP client. Wrap it in a custom `DioClient` class — never use `Dio` directly in repositories or data sources.

## Data Layer Structure

Inside each feature, the data layer follows this structure:

```
data/
├── data_source/    # Remote and local data sources
├── model/          # API request/response models (Freezed + JSON serializable)
└── repository/     # Repository implementations
```

## Requirements

- Use the **repository pattern**: data sources → repository impl → domain interface.
- Handle all exceptions and map them to domain-level failures — never expose `DioException` to upper layers.
- Return custom response wrappers (e.g., `AppResponse<T>`) from data sources.
- Use **interceptors** for:
  - Auth token injection on every request
  - Token refresh on `401` responses
  - Global error logging
- Store tokens securely via `flutter_secure_storage` — never in plain `SharedPreferences`.
- **No API calls from UI** — always delegate through the Application layer.
- Check network connectivity via `connectivity_plus` before making requests.