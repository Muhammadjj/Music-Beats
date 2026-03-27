/// Network Configuration
/// Contains environment-specific network settings

part of '../export.dart';

class NetworkConfig {
  static String _baseUrl =
      'https://api.example.com'; // Will be overridden by app config
  static Duration _connectTimeout = NetworkConstants.connectTimeout;
  static Duration _receiveTimeout = NetworkConstants.receiveTimeout;
  static Duration _sendTimeout = NetworkConstants.sendTimeout;

  // Getters
  static String get baseUrl => _baseUrl;
  static Duration get connectTimeout => _connectTimeout;
  static Duration get receiveTimeout => _receiveTimeout;
  static Duration get sendTimeout => _sendTimeout;

  // Setters for runtime configuration
  static void setBaseUrl(String url) => _baseUrl = url;
  static void setConnectTimeout(Duration timeout) => _connectTimeout = timeout;
  static void setReceiveTimeout(Duration timeout) => _receiveTimeout = timeout;
  static void setSendTimeout(Duration timeout) => _sendTimeout = timeout;

  // Initialize with app configuration
  static void initializeWithAppConfig() {
    try {
      // This will use the AppNetworkConfig if available
      _baseUrl = AppNetworkConfig.apiBaseUrl;
      _connectTimeout = Duration(
        seconds: AppNetworkConfig.connectTimeoutSeconds,
      );
      _receiveTimeout = Duration(
        seconds: AppNetworkConfig.receiveTimeoutSeconds,
      );
      _sendTimeout = Duration(seconds: AppNetworkConfig.sendTimeoutSeconds);
    } catch (e) {
      // Fallback to default values if AppNetworkConfig is not available
      if (kDebugMode) {
        debugPrint('AppNetworkConfig not found, using default values');
      }
    }
  }

  // Environment-specific configurations
  static void configureForDevelopment() {
    try {
      _baseUrl = AppNetworkConfig.developmentBaseUrl;
    } catch (e) {
      _baseUrl = 'https://dev-api.example.com';
    }
  }

  static void configureForStaging() {
    try {
      _baseUrl = AppNetworkConfig.stagingBaseUrl;
    } catch (e) {
      _baseUrl = 'https://staging-api.example.com';
    }
  }

  static void configureForProduction() {
    try {
      _baseUrl = AppNetworkConfig.productionBaseUrl;
    } catch (e) {
      _baseUrl = 'https://api.example.com';
    }
  }
}
