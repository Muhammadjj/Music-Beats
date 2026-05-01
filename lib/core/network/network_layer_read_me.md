# Network Module (music_beats)

This document explains how `lib/core/network` works in the `music_beats` project.

It also fixes old references that were incorrect in earlier docs:
- package name is `music_beats` (not `peak_performance`)
- this is not a "Restaurant Manager" module
- core service methods return `Future<Either<Failure, T>>`, so examples should use `fold(...)` instead of `response.success`

## Structure

```text
lib/core/network/
|- app_network_config.dart            # App-level network source of truth
|- export.dart                        # Single entrypoint, all files are part of this library
|- configs/network_config.dart        # Runtime config (base URL, timeouts)
|- constants/network_constants.dart   # Status codes, headers, default constants
|- enums/network_enums.dart           # NetworkResponse + extension to Failure
|- handlers/error_handler.dart        # DioException -> Failure mapping
|- helpers/network_helper.dart        # Simple raw Dio helper (returns Response)
|- interceptors/token_interceptor.dart# Adds bearer token, handles 401
|- models/failure.dart                # Failure models
|- models/network_response.dart       # User-facing response messages
|- providers/network_providers.dart   # Riverpod DI providers
|- services/api_service.dart          # Abstract API contract
|- services/dio_service.dart          # Dio implementation (Either-based)
|- utils/network_utils.dart           # Utility helpers
```

## How It Works (Folder by Folder)

### `configs`
`NetworkConfig` keeps runtime values:
- `baseUrl`
- `connectTimeout`
- `receiveTimeout`
- `sendTimeout`

It can be initialized from `AppNetworkConfig` by calling:
- `NetworkConfig.initializeWithAppConfig()`

### `providers`
`network_providers.dart` wires everything through Riverpod:
- `tokenProvider`: stores and exposes token state (`TokenState`)
- `dioProvider`: builds Dio with base URL, timeouts, and default headers
- `tokenInterceptorProvider`: creates interceptor to attach auth token
- `apiServiceProvider`: exposes `ApiService` (actual implementation is `DioApiService`)
- `networkHelperProvider`: exposes simple helper for raw response calls

### `models`
`failure.dart` defines `Failure` and specific types:
- `ServerFailure`
- `NetworkFailure`
- `AuthFailure`
- `TimeoutFailure`
- `CacheFailure`

These are used as the `Left` side of `Either<Failure, T>`.

### `handlers`
`ErrorHandler` converts Dio errors into `Failure` objects.
Examples:
- timeout -> timeout failure message
- no internet / host lookup -> no internet failure
- 401 -> session expired failure
- other bad response -> uses response code + backend message when available

### `services`
`ApiService` is the interface.
`DioApiService` is the real implementation.

Each method (`get/post/put/patch/delete`) returns:
- `Right<T>` on success
- `Left<Failure>` on failure

So callers should handle result with `fold(...)` or `isLeft/isRight` style.

## Request Lifecycle

1. Feature/repository reads `apiServiceProvider`.
2. `ApiService` method is called (for example `post`).
3. Dio sends request with base URL and headers from providers.
4. `TokenInterceptor` adds `Authorization: Bearer <token>` if token exists.
5. Response is decoded:
- if `decoder` is passed, decoder maps raw JSON -> typed model
- if not, raw `res.data` is returned
6. Errors are mapped by `ErrorHandler` into `Failure`.
7. Caller receives `Either<Failure, T>` and handles both cases.

## Correct Import

```dart
import 'package:music_beats/core/network/export.dart';
```

## Correct Usage Pattern (`Either<Failure, T>`)

```dart
final api = ref.read(apiServiceProvider);

final result = await api.post<Map<String, dynamic>>(
  AppNetworkConfig.verifyLoginEndpoint,
  data: {
    'LoginName': loginName,
    'Password': password,
  },
);

result.fold(
  (failure) {
    // Failure case
    debugPrint('Login failed: ${failure.code} ${failure.message}');
  },
  (data) {
    // Success case
    debugPrint('Login response: $data');
  },
);
```

## If Backend Uses Envelope Like `{ success, data }`

If your backend sends envelope responses, decode explicitly and still keep `Either` handling:

```dart
class ApiEnvelope<T> {
  ApiEnvelope({required this.success, required this.data});

  final bool success;
  final T data;

  factory ApiEnvelope.fromJson(
    Map<String, dynamic> json,
    T Function(dynamic raw) dataDecoder,
  ) {
    return ApiEnvelope<T>(
      success: json['success'] == true,
      data: dataDecoder(json['data']),
    );
  }
}

final result = await api.post<ApiEnvelope<dynamic>>(
  AppNetworkConfig.verifyLoginEndpoint,
  data: {'LoginName': loginName, 'Password': password},
  decoder: (raw) => ApiEnvelope<dynamic>.fromJson(
    raw as Map<String, dynamic>,
    (d) => d,
  ),
);
```

Important: `response.success` should be used only after decoding a typed envelope model, not as a direct return from `ApiService`.

## App Config Notes

From `app_network_config.dart`:
- `verifyLoginEndpoint = '/Login/Login'`
- `apiBaseUrl` resolves from `AppSharedPreferences.getLocalServerUrl()`
- fallback base URLs are defined for development/staging/production

This means base URL can be changed dynamically through shared preferences without changing service code.

## Token Handling

- set token: `ref.read(tokenProvider.notifier).setToken(token)`
- clear token: `ref.read(tokenProvider.notifier).clearToken()`
- interceptor auto-adds token on outgoing requests
- on 401, token is cleared by interceptor logic

## When to Use `ApiService` vs `NetworkHelper`

Use `ApiService` for app/business layers:
- typed decoding
- centralized failure handling
- `Either<Failure, T>`

Use `NetworkHelper` only for simple/raw calls when you specifically need `Response<dynamic>`.

## Recommended Project Pattern

In repositories/features:
- call `ApiService`
- decode to domain models in `decoder`
- return `Either<Failure, DomainModel>` to caller

This keeps network logic consistent and testable across the app.
