/// Network Utilities
/// Helper functions and utilities for network operations

part of '../export.dart';

class NetworkUtils {
  /// Check if the response is successful
  static bool isSuccessfulResponse(int statusCode) {
    return statusCode >= 200 && statusCode < 300;
  }

  /// Extract error message from response
  static String extractErrorMessage(dynamic response) {
    if (response is Map<String, dynamic>) {
      return (response['message'] ?? response['error'] ?? 'Unknown error')
          .toString();
    }
    return response?.toString() ?? 'Unknown error';
  }

  /// Format URL with parameters
  static String formatUrl(
    String baseUrl,
    String endpoint, {
    Map<String, dynamic>? params,
  }) {
    var url = '$baseUrl/$endpoint'.replaceAll('//', '/');
    if (params != null && params.isNotEmpty) {
      final queryString = params.entries
          .map((entry) => '${entry.key}=${entry.value}')
          .join('&');
      url += '?$queryString';
    }
    return url;
  }

  /// Convert response to JSON
  static Map<String, dynamic>? responseToJson(dynamic response) {
    try {
      if (response is Map<String, dynamic>) {
        return response;
      }
      if (response is String) {
        return {'message': response};
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Check internet connectivity (basic implementation)
  static Future<bool> hasInternetConnection() async {
    try {
      // Basic connectivity check - you may want to use connectivity_plus package
      return true; // Placeholder
    } catch (e) {
      return false;
    }
  }

  /// Retry mechanism for network calls
  static Future<T> retryNetworkCall<T>(
    Future<T> Function() networkCall, {
    int maxRetries = NetworkConstants.maxRetries,
    Duration delay = NetworkConstants.retryDelay,
  }) async {
    int attempts = 0;
    while (attempts < maxRetries) {
      try {
        return await networkCall();
      } catch (e) {
        attempts++;
        if (attempts >= maxRetries) {
          rethrow;
        }
        await Future<void>.delayed(delay);
      }
    }
    throw Exception('Max retries exceeded');
  }
}
