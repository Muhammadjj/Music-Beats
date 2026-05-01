import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AppSharedPreferences {
  AppSharedPreferences._();

  static SharedPreferences? _prefs;
  static SharedPreferences get prefs {
    final p = _prefs;
    if (p == null) {
      throw StateError(
        'SharedPreferences not initialized. Call initialization() first.',
      );
    }
    return p;
  }

  static void setPrefs(SharedPreferences prefs) {
    _prefs = prefs;
  }

  static bool get hasPrefs => _prefs != null;

  // Keys
  static const String _userDataKey = 'user_data';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _authTokenKey = 'auth_token';
  // static const String _baseUrlKey = 'base_url';
  static const String _localServerUrlKey = 'local_server_url';
  static const String _onlineServerUrlKey = 'online_server_url';
  static const String _settingsPasswordKey = 'settings_password';
  static const String _appVersionKey = 'app_version';
  static const String _useOnlineServerKey = 'use_online_server';

  // Additional login data keys
  static const String _appExpiryKey = 'app_expiry';
  static const String _shiftDataKey = 'shift_data';
  static const String _sessionDataKey = 'session_data';
  static const String _companyNameKey = 'company_name';

  // Theme Keys
  static const String _themeModeKey = 'theme_mode';
  static const String _themePaletteKey = 'theme_palette';
  static const String _useDynamicThemeKey = 'use_dynamic_theme';
  static const String _customPrimaryColorKey = 'custom_primary_color';
  static const String _customSecondaryColorKey = 'custom_secondary_color';
  static const String _customAccentColorKey = 'custom_accent_color';

  // OnBoarding Keys
  static const String onBoardingCompletedKey = 'on_boarding_completed';

  // User authentication methods
  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    if (hasPrefs) {
      await prefs.setString(_userDataKey, jsonEncode(userData));
      await prefs.setBool(_isLoggedInKey, true);
    }
  }

  static Map<String, dynamic>? getUserData() {
    if (hasPrefs) {
      final userData = prefs.getString(_userDataKey);
      if (userData != null) {
        return jsonDecode(userData) as Map<String, dynamic>;
      }
    }
    return null;
  }

  static bool isLoggedIn() {
    if (hasPrefs) {
      return prefs.getBool(_isLoggedInKey) ?? false;
    }
    return false;
  }

  static Future<void> saveAuthToken(String token) async {
    if (hasPrefs) {
      await prefs.setString(_authTokenKey, token);
    }
  }

  static String? getAuthToken() {
    if (hasPrefs) {
      return prefs.getString(_authTokenKey);
    }
    return null;
  }

  static Future<void> clearUserData() async {
    if (hasPrefs) {
      await prefs.remove(_userDataKey);
      await prefs.remove(_isLoggedInKey);
      await prefs.remove(_authTokenKey);

      // Also clear additional login data
      await clearAdditionalLoginData();
    }
  }

  // Helper method to get user role
  static int? getUserRole() {
    final userData = getUserData();
    if (userData != null) {
      return userData['RoleID'] as int?;
    }
    return null;
  }

  // Helper method to get user ID
  static int? getUserId() {
    final userData = getUserData();
    if (userData != null) {
      // Try ERPUserID first (new API), fallback to LoginUserID (old API)
      return userData['ERPUserID'] as int? ?? userData['LoginUserID'] as int?;
    }
    return null;
  }

  // ============ THEME METHODS ============

  /// Save theme mode (light, dark, system)
  static Future<void> saveThemeMode(String mode) async {
    if (hasPrefs) {
      await prefs.setString(_themeModeKey, mode);
    }
  }

  /// Get saved theme mode
  static String? getThemeMode() {
    if (hasPrefs) {
      return prefs.getString(_themeModeKey);
    }
    return null;
  }

  /// Save theme palette name
  static Future<void> saveThemePalette(String palette) async {
    if (hasPrefs) {
      await prefs.setString(_themePaletteKey, palette);
    }
  }

  /// Get saved theme palette
  static String? getThemePalette() {
    if (hasPrefs) {
      return prefs.getString(_themePaletteKey);
    }
    return null;
  }

  /// Save dynamic theme preference
  static Future<void> saveUseDynamicTheme(bool useDynamic) async {
    if (hasPrefs) {
      await prefs.setBool(_useDynamicThemeKey, useDynamic);
    }
  }

  /// Get dynamic theme preference
  static bool getUseDynamicTheme() {
    if (hasPrefs) {
      return prefs.getBool(_useDynamicThemeKey) ?? true;
    }
    return true;
  }

  /// Save custom primary color
  static Future<void> saveCustomPrimaryColor(int colorValue) async {
    if (hasPrefs) {
      await prefs.setInt(_customPrimaryColorKey, colorValue);
    }
  }

  /// Get custom primary color
  static int? getCustomPrimaryColor() {
    if (hasPrefs) {
      return prefs.getInt(_customPrimaryColorKey);
    }
    return null;
  }

  /// Save custom secondary color
  static Future<void> saveCustomSecondaryColor(int colorValue) async {
    if (hasPrefs) {
      await prefs.setInt(_customSecondaryColorKey, colorValue);
    }
  }

  /// Get custom secondary color
  static int? getCustomSecondaryColor() {
    if (hasPrefs) {
      return prefs.getInt(_customSecondaryColorKey);
    }
    return null;
  }

  /// Save custom accent color
  static Future<void> saveCustomAccentColor(int colorValue) async {
    if (hasPrefs) {
      await prefs.setInt(_customAccentColorKey, colorValue);
    }
  }

  /// Get custom accent color
  static int? getCustomAccentColor() {
    if (hasPrefs) {
      return prefs.getInt(_customAccentColorKey);
    }
    return null;
  }

  /// Clear all theme preferences
  static Future<void> clearThemePreferences() async {
    if (hasPrefs) {
      await prefs.remove(_themeModeKey);
      await prefs.remove(_themePaletteKey);
      await prefs.remove(_useDynamicThemeKey);
      await prefs.remove(_customPrimaryColorKey);
      await prefs.remove(_customSecondaryColorKey);
      await prefs.remove(_customAccentColorKey);
    }
  }

  // ============ BASE URL METHODS ============

  // /// Save base URL
  // static Future<void> saveBaseUrl(String baseUrl) async {
  //   if (hasPrefs) {
  //     await prefs.setString(_baseUrlKey, baseUrl);
  //   }
  // }

  // /// Get saved base URL or return default
  // static String getBaseUrl() {
  //   if (hasPrefs) {
  //     return prefs.getString(_baseUrlKey) ?? 'http://192.168.7.7:86';
  //   }
  //   return 'http://192.168.7.7:86';
  // }

  // /// Clear base URL (revert to default)
  // static Future<void> clearBaseUrl() async {
  //   if (hasPrefs) {
  //     await prefs.remove(_baseUrlKey);
  //   }
  // }

  // ============ LOCAL/ONLINE SERVER METHODS ============

  /// Save local server URL
  static Future<void> saveLocalServerUrl(String url) async {
    if (hasPrefs) {
      // Ensure URL has http:// prefix
      final formattedUrl = url.contains('http') ? url : 'http://$url';
      await prefs.setString(_localServerUrlKey, formattedUrl);
    }
  }

  /// Get local server URL or return default
  static String getLocalServerUrl() {
    if (hasPrefs) {
      final url =
          prefs.getString(_localServerUrlKey) ?? 'http://192.168.7.9:499';
      return url.contains('http') ? url : 'http://$url';
    }
    return 'http://192.168.7.9:499';
  }
  //! http://192.168.7.7:86

  /// Save online server URL
  static Future<void> saveOnlineServerUrl(String url) async {
    if (hasPrefs) {
      // Ensure URL has http:// prefix
      final formattedUrl = url.contains('http') ? url : 'http://$url';
      await prefs.setString(_onlineServerUrlKey, formattedUrl);
    }
  }

  /// Get online server URL or return default
  static String getOnlineServerUrl() {
    if (hasPrefs) {
      final url =
          prefs.getString(_onlineServerUrlKey) ?? 'http://202.163.87.140:86';
      return url.contains('http') ? url : 'http://$url';
    }
    return 'http://202.163.87.140:86';
  }

  /// Save server preference (true = online, false = local)
  static Future<void> saveUseOnlineServer(bool useOnline) async {
    if (hasPrefs) {
      await prefs.setBool(_useOnlineServerKey, useOnline);
    }
  }

  /// Get server preference
  static bool getUseOnlineServer() {
    if (hasPrefs) {
      return prefs.getBool(_useOnlineServerKey) ?? false; // Default to local
    }
    return false;
  }

  /// Save settings password
  static Future<void> saveSettingsPassword(String password) async {
    if (hasPrefs) {
      await prefs.setString(_settingsPasswordKey, password);
    }
  }

  /// Get settings password
  static String? getSettingsPassword() {
    if (hasPrefs) {
      return prefs.getString(_settingsPasswordKey);
    }
    return null;
  }

  /// Save app version
  static Future<void> saveAppVersion(String version) async {
    if (hasPrefs) {
      await prefs.setString(_appVersionKey, version);
    }
  }

  /// Get app version
  static String? getAppVersion() {
    if (hasPrefs) {
      return prefs.getString(_appVersionKey);
    }
    return null;
  }

  /// Clear server settings
  static Future<void> clearServerSettings() async {
    if (hasPrefs) {
      await prefs.remove(_localServerUrlKey);
      await prefs.remove(_onlineServerUrlKey);
      await prefs.remove(_useOnlineServerKey);
    }
  }

  // ============ ADDITIONAL LOGIN DATA METHODS ============

  /// Save app expiry token
  static Future<void> saveAppExpiry(String appExpiry) async {
    if (hasPrefs) {
      await prefs.setString(_appExpiryKey, appExpiry);
    }
  }

  /// Get app expiry token
  static String? getAppExpiry() {
    if (hasPrefs) {
      return prefs.getString(_appExpiryKey);
    }
    return null;
  }

  /// Save shift data
  static Future<void> saveShiftData({
    required int shiftId,
    required String shiftTitle,
  }) async {
    if (hasPrefs) {
      final shiftData = {'shiftId': shiftId, 'shiftTitle': shiftTitle};
      await prefs.setString(_shiftDataKey, jsonEncode(shiftData));
    }
  }

  /// Get shift data
  static Map<String, dynamic>? getShiftData() {
    if (hasPrefs) {
      final shiftData = prefs.getString(_shiftDataKey);
      if (shiftData != null) {
        return jsonDecode(shiftData) as Map<String, dynamic>;
      }
    }
    return null;
  }

  /// Get current shift ID
  static int? getCurrentShiftId() {
    final shiftData = getShiftData();
    return shiftData?['shiftId'] as int?;
  }

  /// Get current shift title
  static String? getCurrentShiftTitle() {
    final shiftData = getShiftData();
    return shiftData?['shiftTitle'] as String?;
  }

  /// Save session data
  static Future<void> saveSessionData({
    required int dailyBalancesId,
    required String dailyDate,
    required int sessionId,
  }) async {
    if (hasPrefs) {
      final sessionData = {
        'dailyBalancesId': dailyBalancesId,
        'dailyDate': dailyDate,
        'sessionId': sessionId,
      };
      await prefs.setString(_sessionDataKey, jsonEncode(sessionData));
    }
  }

  /// Get session data
  static Map<String, dynamic>? getSessionData() {
    if (hasPrefs) {
      final sessionData = prefs.getString(_sessionDataKey);
      if (sessionData != null) {
        return jsonDecode(sessionData) as Map<String, dynamic>;
      }
    }
    return null;
  }

  /// Get current session ID
  static int? getCurrentSessionId() {
    final sessionData = getSessionData();
    return sessionData?['sessionId'] as int?;
  }

  /// Get daily balances ID
  static int? getDailyBalancesId() {
    final sessionData = getSessionData();
    return sessionData?['dailyBalancesId'] as int?;
  }

  /// Get daily date
  static String? getDailyDate() {
    final sessionData = getSessionData();
    return sessionData?['dailyDate'] as String?;
  }

  /// Save company name
  static Future<void> saveCompanyName(String companyName) async {
    if (hasPrefs) {
      await prefs.setString(_companyNameKey, companyName);
    }
  }

  /// Get company name
  static String? getCompanyName() {
    if (hasPrefs) {
      return prefs.getString(_companyNameKey);
    }
    return null;
  }

  /// Save all additional login data at once
  static Future<void> saveAdditionalLoginData(
    Map<String, dynamic> additionalData,
  ) async {
    if (hasPrefs) {
      // Save app expiry
      if (additionalData['appExpiry'] != null) {
        await saveAppExpiry(additionalData['appExpiry'] as String);
      }

      // Save shift data
      if (additionalData['shiftId'] != null &&
          additionalData['shiftTitle'] != null) {
        await saveShiftData(
          shiftId: additionalData['shiftId'] as int,
          shiftTitle: additionalData['shiftTitle'] as String,
        );
      }

      // Save session data
      if (additionalData['dailyBalancesId'] != null &&
          additionalData['dailyDate'] != null &&
          additionalData['sessionId'] != null) {
        await saveSessionData(
          dailyBalancesId: additionalData['dailyBalancesId'] as int,
          dailyDate: additionalData['dailyDate'] as String,
          sessionId: additionalData['sessionId'] as int,
        );
      }

      // Save company name
      if (additionalData['companyName'] != null) {
        await saveCompanyName(additionalData['companyName'] as String);
      }
    }
  }

  /// Clear additional login data
  static Future<void> clearAdditionalLoginData() async {
    if (hasPrefs) {
      await prefs.remove(_appExpiryKey);
      await prefs.remove(_shiftDataKey);
      await prefs.remove(_sessionDataKey);
      await prefs.remove(_companyNameKey);
    }
  }

  // ============ SERVING AREAS CACHING METHODS ============

  static const String _cachedServingAreasKey = 'cached_serving_areas';

  /// Save cached serving areas
  static Future<void> saveCachedServingAreas(
    List<Map<String, dynamic>> servingAreas,
  ) async {
    if (hasPrefs) {
      await prefs.setString(_cachedServingAreasKey, jsonEncode(servingAreas));
    }
  }

  /// Get cached serving areas
  static List<Map<String, dynamic>>? getCachedServingAreas() {
    if (hasPrefs) {
      final areasData = prefs.getString(_cachedServingAreasKey);
      if (areasData != null) {
        final List<dynamic> decoded = jsonDecode(areasData) as List<dynamic>;
        return decoded.map((e) => e as Map<String, dynamic>).toList();
      }
    }
    return null;
  }

  /// Clear cached serving areas
  static Future<void> clearCachedServingAreas() async {
    if (hasPrefs) {
      await prefs.remove(_cachedServingAreasKey);
    }
  }

  // ============ SERVING UNITS CACHING METHODS ============

  static const String _cachedServingUnitsPrefix = 'cached_serving_units_';

  /// Save cached serving units for specific serving area
  static Future<void> saveCachedServingUnits(
    int servingAreaId,
    List<Map<String, dynamic>> servingUnits,
  ) async {
    if (hasPrefs) {
      final key = '$_cachedServingUnitsPrefix$servingAreaId';
      await prefs.setString(key, jsonEncode(servingUnits));
    }
  }

  /// Get cached serving units for specific serving area
  static List<Map<String, dynamic>>? getCachedServingUnits(int servingAreaId) {
    if (hasPrefs) {
      final key = '$_cachedServingUnitsPrefix$servingAreaId';
      final unitsData = prefs.getString(key);
      if (unitsData != null) {
        final List<dynamic> decoded = jsonDecode(unitsData) as List<dynamic>;
        return decoded.map((e) => e as Map<String, dynamic>).toList();
      }
    }
    return null;
  }

  /// Clear cached serving units for specific serving area
  static Future<void> clearCachedServingUnits(String servingAreaId) async {
    if (hasPrefs) {
      final key = '$_cachedServingUnitsPrefix$servingAreaId';
      await prefs.remove(key);
    }
  }

  /// Clear all cached serving units
  static Future<void> clearAllCachedServingUnits() async {
    if (hasPrefs) {
      final keys = prefs.getKeys();
      final servingUnitsKeys = keys.where(
        (key) => key.startsWith(_cachedServingUnitsPrefix),
      );
      for (final key in servingUnitsKeys) {
        await prefs.remove(key);
      }
    }
  }

  // ============ PRODUCT CATEGORIES CACHING METHODS ============

  static const String _cachedProductCategoriesKey = 'cached_product_categories';

  /// Save cached product categories
  static Future<void> saveCachedProductCategories(
    List<Map<String, dynamic>> productCategories,
  ) async {
    if (hasPrefs) {
      await prefs.setString(
        _cachedProductCategoriesKey,
        jsonEncode(productCategories),
      );
    }
  }

  /// Get cached product categories
  static List<Map<String, dynamic>>? getCachedProductCategories() {
    if (hasPrefs) {
      final categoriesData = prefs.getString(_cachedProductCategoriesKey);
      if (categoriesData != null) {
        final List<dynamic> decoded =
            jsonDecode(categoriesData) as List<dynamic>;
        return decoded.map((e) => e as Map<String, dynamic>).toList();
      }
    }
    return null;
  }

  /// Clear cached product categories
  static Future<void> clearCachedProductCategories() async {
    if (hasPrefs) {
      await prefs.remove(_cachedProductCategoriesKey);
    }
  }

  //! ============ ON-BOARDING METHODS ============

  /// Mark on-boarding as completed
  static Future<void> setOnBoardingCompleted() async {
    if (hasPrefs) {
      await prefs.setBool(onBoardingCompletedKey, true);
    }
  }

  /// Check if on-boarding is completed
  static bool isOnBoardingCompleted() {
    if (hasPrefs) {
      return prefs.getBool(onBoardingCompletedKey) ?? false;
    }
    return false;
  }

  /// Reset on-boarding (for testing)
  static Future<void> resetOnBoarding() async {
    if (hasPrefs) {
      await prefs.remove(onBoardingCompletedKey);
    }
  }
}
