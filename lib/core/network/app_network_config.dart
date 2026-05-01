import 'package:music_beats/core/local_storage/app_shared_preferences.dart';

/// App Network Configuration
/// This is the single source of truth for all network-related settings
///
/// Change values here to modify the entire app's network behavior
/// All network components will automatically use these values

class AppNetworkConfig {
  // ============ BASE URLs ============
  /// Development API base URL.
  static const String developmentBaseUrl = 'http://192.168.7.9:499';

  /// Staging API base URL.
  static const String stagingBaseUrl = 'http://192.168.7.9:133';

  /// Production API base URL.
  static const String productionBaseUrl = 'http://192.168.7.60:90';

  /// Base URLs grouped by environment for quick lookup.
  static const Map<String, String> baseUrls = {
    'development': developmentBaseUrl,
    'staging': stagingBaseUrl,
    'production': productionBaseUrl,
  };

  /// Get current base URL from SharedPreferences or return default
  static String get currentBaseUrl {
    // Try to get from SharedPreferences first, fallback to default
    try {
      return AppSharedPreferences.getLocalServerUrl();
    } catch (e) {
      // If SharedPreferences not initialized, return default
      return developmentBaseUrl;
    }
  }

  // ============ API CONFIGURATION ============
  /// API version
  static const String apiVersion = '';

  /// Full API base URL (now uses configurable base URL)
  static String get apiBaseUrl => currentBaseUrl;

  // ============ TIMEOUT CONFIGURATION ============
  /// Connection timeout in seconds
  static const int connectTimeoutSeconds = 30;

  /// Receive timeout in seconds
  static const int receiveTimeoutSeconds = 30;

  /// Send timeout in seconds
  static const int sendTimeoutSeconds = 30;

  // ============ RETRY CONFIGURATION ============
  /// Maximum number of retry attempts
  static const int maxRetries = 3;

  /// Delay between retry attempts in seconds
  static const int retryDelaySeconds = 2;

  // ============ CACHE CONFIGURATION ============
  /// Enable/disable caching
  static const bool enableCaching = true;

  /// Cache duration in hours
  static const int cacheDurationHours = 24;

  // ============ LOGGING CONFIGURATION ============
  /// Enable/disable request logging
  static const bool enableRequestLogging = true;

  /// Enable/disable response logging
  static const bool enableResponseLogging = true;

  /// Enable/disable error logging
  static const bool enableErrorLogging = true;

  // ============ SECURITY CONFIGURATION ============
  /// Enable/disable SSL certificate validation
  static const bool validateCertificates = true;

  /// Enable/disable token auto-refresh
  static const bool enableTokenAutoRefresh = true;

  // ============ API ENDPOINTS ============
  /// Database endpoints
  static const String getDatabasesEndpoint =
      '/api/ConnectionDB/GetDatabasesNameFromDBServer';

  /// Authentication endpoints
  static const String verifyLoginEndpoint = '/Login/Login';
  // static const String verifyLoginEndpoint = '/api/Login/VerifyLogin';

  // ============ HTTP HEADERS ============
  /// Default headers for all requests
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'X-Requested-With': 'XMLHttpRequest',
  };

  // ============ STATUS CODES ============
  /// Success status codes
  static const List<int> successStatusCodes = [200, 201, 202, 204];

  /// Client error status codes
  static const List<int> clientErrorStatusCodes = [400, 401, 403, 404, 422];

  /// Server error status codes
  static const List<int> serverErrorStatusCodes = [500, 502, 503, 504];

  // ============ HELPER METHODS ============
  /// Get full URL for an endpoint
  static String getFullUrl(String endpoint) {
    return '$apiBaseUrl$endpoint';
  }

  /// Check if status code indicates success
  static bool isSuccessStatusCode(int statusCode) {
    return successStatusCodes.contains(statusCode);
  }

  /// Check if status code indicates client error
  static bool isClientError(int statusCode) {
    return clientErrorStatusCodes.contains(statusCode);
  }

  /// Check if status code indicates server error
  static bool isServerError(int statusCode) {
    return serverErrorStatusCodes.contains(statusCode);
  }
}
