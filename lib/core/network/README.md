# 🌐 Network Module

A comprehensive, production-ready network layer for the Restaurant Manager application, built with Flutter and Dio. This module provides robust API integration, error handling, and authentication management with seamless integration to the role-based architecture.

## 📁 Structure Overview

```
lib/core/network/
├── 📄 export.dart                    # Main export file - import this everywhere
├── 📁 configs/
│   └── network_config.dart           # Runtime network configuration
├── 📁 constants/
│   └── network_constants.dart        # Network constants & response codes
├── 📁 enums/
│   └── network_enums.dart            # Network enums & extensions
├── 📁 handlers/
│   └── error_handler.dart            # Centralized error handling
├── 📁 helpers/
│   └── network_helper.dart           # Basic Dio wrapper utilities
├── 📁 interceptors/
│   └── token_interceptor.dart        # JWT token management
├── 📁 models/
│   ├── failure.dart                  # Failure and error models
│   └── network_response.dart         # Response message models
├── 📁 providers/
│   └── network_providers.dart        # Riverpod providers for DI
├── 📁 services/
│   ├── api_service.dart              # Abstract API service interface
│   └── dio_service.dart              # Concrete Dio implementation
└── 📁 utils/
    └── network_utils.dart            # Network utility functions
```

## 🚀 Quick Start

### 1. Import the Module

```dart
import 'package:peak_performance/core/network/export.dart';
```

### 2. Configure Network Settings

```dart
void main() {
  // Initialize network configuration
  NetworkConfig.initializeWithAppConfig();

  // Or configure for specific environment
  NetworkConfig.configureForDevelopment();

  runApp(MyApp());
}
```

### 3. Use in Your Services

```dart
class AuthService extends ConsumerWidget {
  static Future<LoginResponse> login(String username, String password) async {
    final apiService = container.read(apiServiceProvider);

    try {
      final response = await apiService.post(
        '/VerifyLogin',
        data: LoginRequest(
          loginName: username,
          password: password,
        ).toJson(),
      );

      return LoginResponse.fromJson(response.data);
    } catch (e) {
      throw NetworkException('Login failed: ${e.toString()}');
    }
  }
}
```

## 🔧 Configuration

### App-Level Configuration

Edit `lib/config/network/app_network_config.dart`:

```dart
class AppNetworkConfig {
  // Current Restaurant Manager API Configuration
  static const String baseUrl = 'http://192.168.7.60:90/api/EduIMS';

  // Timeout configuration
  static const int connectTimeoutSeconds = 30;
  static const int receiveTimeoutSeconds = 60;
  static const int sendTimeoutSeconds = 30;

  // API Endpoints
  static const String verifyLoginEndpoint = '/VerifyLogin';
  static const String userDataEndpoint = '/GetUserData';
  static const String dashboardEndpoint = '/GetDashboardData';
  static const String reportsEndpoint = '/GetReports';
  static const String tasksEndpoint = '/GetTasks';

  // Headers
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
}
```

### Runtime Configuration

```dart
// Initialize with Restaurant Manager configuration
NetworkConfig.initializeWithAppConfig();

// Or configure manually
NetworkConfig.configureFor(
  baseUrl: 'http://192.168.7.60:90/api/EduIMS',
  timeouts: NetworkTimeouts(
    connect: Duration(seconds: 30),
    receive: Duration(seconds: 60),
    send: Duration(seconds: 30),
  ),
);
```

## 🌐 Restaurant Manager API Integration

### Authentication Service

```dart
class AuthService {
  static Future<LoginResponse> verifyLogin({
    required String loginName,
    required String password,
  }) async {
    final apiService = container.read(apiServiceProvider);

    try {
      final response = await apiService.post(
        '/VerifyLogin',
        data: {
          'LoginName': loginName,
          'Password': password,
        },
      );

      if (response.success && response.data.isNotEmpty) {
        return LoginResponse.fromJson(response.data[0]);
      } else {
        throw NetworkException('Invalid credentials');
      }
    } catch (e) {
      throw NetworkException('Login failed: ${e.toString()}');
    }
  }
}
```

### User Data Service

```dart
class UserRepository {
  static Future<UserData> getUserData(int userId) async {
    final apiService = container.read(apiServiceProvider);

    try {
      final response = await apiService.get(
        '/GetUserData',
        queryParameters: {'userId': userId},
      );

      return UserData.fromJson(response.data);
    } catch (e) {
      throw NetworkException('Failed to fetch user data');
    }
  }
  }
}
```

### Using NetworkHelper (Simple)

```dart
class SimpleApiCalls {
  final networkHelper = NetworkHelper(baseUrl: 'https://api.example.com');

  Future<Response> getUsers() async {
    return await networkHelper.get(endPoint: '/users');
  }

  Future<Response> createUser(Map<String, dynamic> userData) async {
    return await networkHelper.post(
      endPoint: '/users',
      params: userData,
    );
  }
}
```

## 🔐 Authentication & Token Management

### Automatic Token Handling

The network layer automatically handles JWT tokens:

```dart
// Set token (usually after login)
ref.read(tokenProvider.notifier).setToken('your-jwt-token');

// Token is automatically added to requests
final response = await apiService.get('/protected-endpoint');

// Clear token (usually on logout)
ref.read(tokenProvider.notifier).clearToken();
```

### Token State Management

```dart
class AuthWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokenState = ref.watch(tokenProvider);

    if (tokenState.hasValidToken) {
      return DashboardScreen();
    } else {
      return LoginScreen();
    }
  }
}
```

## 🚨 Error Handling

### Centralized Error Handling

```dart
// API calls return Either<Failure, T>
final result = await apiService.get<User>('/users/123');

result.fold(
  (failure) {
    // Handle error
    print('Error: ${failure.message} (Code: ${failure.code})');

    if (failure.code == 401) {
      // Handle unauthorized
      navigateToLogin();
    }
  },
  (user) {
    // Handle success
    displayUser(user);
  },
);
```

### Custom Error Types

```dart
// Built-in failure types
ServerFailure      // 5xx errors
NetworkFailure     // Connection issues
AuthFailure        // 401/403 errors
TimeoutFailure     // Timeout errors
CacheFailure       // Cache-related errors
```

## 🛠 Utilities

### Network Utils

```dart
// Check response status
bool isSuccess = NetworkUtils.isSuccessfulResponse(200);

// Extract error messages
String message = NetworkUtils.extractErrorMessage(response.data);

// Format URLs
String url = NetworkUtils.formatUrl('https://api.com', '/users',
  params: {'page': 1, 'limit': 10});

// Retry failed requests
final result = await NetworkUtils.retryNetworkCall(
  () => apiService.get('/unstable-endpoint'),
  maxRetries: 3,
  delay: Duration(seconds: 2),
);
```

### Connectivity Check

```dart
// Basic connectivity check
bool hasInternet = await NetworkUtils.hasInternetConnection();
```

## 📦 Providers

### Available Providers

```dart
// Core providers
final dioProvider = Provider<Dio>((ref) => ...);
final apiServiceProvider = Provider<ApiService>((ref) => ...);
final networkHelperProvider = Provider<NetworkHelper>((ref) => ...);

// Token management
final tokenProvider = NotifierProvider<TokenNotifier, TokenState>(...);
final tokenInterceptorProvider = Provider<TokenInterceptor>((ref) => ...);
```

### Custom Provider Usage

```dart
class MyRepository extends ConsumerWidget {
  Future<List<Item>> fetchItems() async {
    final api = ref.read(apiServiceProvider);
    final result = await api.get<List<Item>>('/items');

    return result.fold(
      (failure) => throw failure,
      (items) => items,
    );
  }
}
```

## 🏗 Architecture Patterns

### Repository Pattern

```dart
abstract class UserRepository {
  Future<Either<Failure, List<User>>> getUsers();
  Future<Either<Failure, User>> getUser(String id);
  Future<Either<Failure, User>> createUser(User user);
}

class NetworkUserRepository implements UserRepository {
  final ApiService _apiService;

  NetworkUserRepository(this._apiService);

  @override
  Future<Either<Failure, List<User>>> getUsers() async {
    return await _apiService.get<List<User>>(
      '/users',
      decoder: (data) => (data as List)
          .map((json) => User.fromJson(json))
          .toList(),
    );
  }
}
```

### Dependency Injection

```dart
final userRepositoryProvider = Provider<UserRepository>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return NetworkUserRepository(apiService);
});
```

## 🧪 Testing

### Mocking Network Layer

```dart
class MockApiService implements ApiService {
  @override
  Future<Either<Failure, T>> get<T>(String path, {decoder}) async {
    // Return mock data
    return Right(mockData as T);
  }
}

// In tests
final container = ProviderContainer(
  overrides: [
    apiServiceProvider.overrideWithValue(MockApiService()),
  ],
);
```

## 🚀 Performance Tips

1. **Use Appropriate HTTP Methods**: GET for fetching, POST for creating, etc.
2. **Implement Caching**: Use Dio's built-in caching or implement custom caching
3. **Handle Timeouts**: Configure appropriate timeout values
4. **Use Pagination**: For large data sets
5. **Compress Requests**: Enable gzip compression
6. **Connection Pooling**: Dio handles this automatically

## 🔄 Migration Guide

### From Old Network Structure

1. **Replace Imports**:

   ```dart
   // Old
   import 'package:peak_performance/core/network/api/api.dart';

   // New
   import 'package:peak_performance/core/network/export.dart';
   ```

2. **Update API Calls**:

   ```dart
   // Old
   final apiClient = ApiClient.create(dio);

   // New
   final apiService = ref.read(apiServiceProvider);
   ```

3. **Update Error Handling**:

   ```dart
   // Old
   try {
     final response = await apiClient.get('/endpoint');
   } catch (e) {
     // Handle error
   }

   // New
   final result = await apiService.get('/endpoint');
   result.fold(
     (failure) => handleError(failure),
     (data) => handleSuccess(data),
   );
   ```

## � Restaurant Manager Specific Implementation

### Current API Configuration

- **Base URL**: `http://192.168.7.60:90/api/EduIMS`
- **Primary Endpoints**:
  - `/VerifyLogin` - User authentication
  - `/GetUserData` - User profile information
  - `/GetDashboardData` - Dashboard content
  - `/GetReports` - User/Admin reports
  - `/GetTasks` - Task management

### Request/Response Format

All APIs follow the Restaurant Manager standard format:

**Request Example (Login)**:

```json
{
  "LoginName": "admin",
  "Password": "1111"
}
```

**Response Example**:

```json
{
  "data": [
    {
      "LoginUserID": 1,
      "FirstName": "ADMINISTRATOR",
      "LastName": null,
      "Email": "admin@edusoftims.com",
      "UserName": "admin",
      "DepartmentID": 6,
      "RoleID": null,
      "IsDepartmentHead": false,
      "IsCashier": false
    }
  ],
  "success": true
}
```

### Integration with Authentication

The network layer is tightly integrated with the authentication system:

```dart
// After successful login, user data is automatically stored
final loginResponse = await AuthService.verifyLogin(
  loginName: username,
  password: password,
);

// User data is stored for subsequent API calls
await SharedPrefsService.storeUser(loginResponse.user);

// Role-based navigation is triggered
if (loginResponse.user.isAdmin) {
  NavigationUtils.goToAdminDashboard(context);
} else {
  NavigationUtils.goToUserDashboard(context);
}
```

### Error Handling Patterns

The application uses consistent error handling:

```dart
try {
  final response = await apiService.post('/VerifyLogin', data: loginData);

  if (response.success && response.data.isNotEmpty) {
    // Handle success
    return LoginResponse.fromJson(response.data[0]);
  } else {
    // Handle API-level failure
    throw NetworkException('Authentication failed');
  }
} on DioException catch (e) {
  // Handle network-level errors
  if (e.response?.statusCode == 401) {
    throw AuthenticationException('Invalid credentials');
  } else if (e.response?.statusCode == 500) {
    throw ServerException('Server error occurred');
  } else {
    throw NetworkException('Network error: ${e.message}');
  }
} catch (e) {
  // Handle unexpected errors
  throw NetworkException('Unexpected error: ${e.toString()}');
}
```

## 📋 Best Practices

1. **Use Proper Error Handling**: Always handle both network and API-level errors
2. **Centralize Configuration**: Keep all network settings in AppNetworkConfig
3. **Use Riverpod Providers**: Leverage dependency injection for testability
4. **Follow EduSoft Format**: Maintain consistency with API request/response format
5. **Implement Retry Logic**: Handle temporary network failures gracefully
6. **Cache User Data**: Store user information locally for offline scenarios
7. **Handle all error cases** explicitly
8. **Log network activity** in development mode
9. **Use type-safe decoders** for JSON parsing
10. **Implement retry logic** for critical requests
11. **Cache responses** when appropriate
12. **Use proper HTTP status codes**
13. **Keep network logic separate** from UI logic

## 🤝 Contributing

When adding new network functionality:

1. Follow the existing folder structure
2. Add new features as `part of '../export.dart'`
3. Update this README
4. Add tests for new functionality
5. Follow the established patterns

---

## 📝 Notes

- This network module is designed to work seamlessly with Riverpod for state management
- All network calls are async and return `Future<Either<Failure, T>>`
- Token management is handled automatically via interceptors
- Error handling is centralized for consistency
- The structure mirrors the theme and navigation modules for architectural consistency
