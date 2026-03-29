/// Simple Theme Manager
/// This file provides an easy-to-use interface for theme management

part of '../export.dart';

enum AppThemeMode { light, dark, system }

class SimpleThemeManager extends StateNotifier<ThemeData> {
  SimpleThemeManager() : super(_getInitialTheme()) {
    _loadSavedTheme();
  }

  AppThemeMode _currentMode = AppThemeMode.system;
  String _currentPalette =
      'Ocean Breeze'; // Changed from 'default' to 'Ocean Breeze'
  bool _useDynamicTheme =
      false; // Changed to false so it uses the prebuilt Ocean Breeze theme by default

  // Dynamic colors storage
  Color? _customPrimaryColor;
  Color? _customSecondaryColor;
  Color? _customAccentColor;

  // ============ PUBLIC METHODS ============

  /// Switch between light and dark theme
  void toggleTheme() {
    switch (_currentMode) {
      case AppThemeMode.light:
        setThemeMode(AppThemeMode.dark);
        break;
      case AppThemeMode.dark:
        setThemeMode(AppThemeMode.light);
        break;
      case AppThemeMode.system:
        setThemeMode(AppThemeMode.light);
        break;
    }
  }

  /// Set specific theme mode
  void setThemeMode(AppThemeMode mode) {
    _currentMode = mode;
    _updateTheme();
    _saveTheme();
  }

  /// Apply a prebuilt palette
  void applyPalette(String paletteName) {
    _currentPalette = paletteName;
    _useDynamicTheme = false;
    _updateTheme();
    _saveTheme();
  }

  /// Use dynamic theme with custom colors
  void useDynamicColors({Color? primary, Color? secondary, Color? accent}) {
    _useDynamicTheme = true;

    // Store custom colors if provided
    if (primary != null) _customPrimaryColor = primary;
    if (secondary != null) _customSecondaryColor = secondary;
    if (accent != null) _customAccentColor = accent;

    _updateTheme();
    _saveTheme();
  }

  /// Reset to default theme
  void resetToDefault() {
    _currentMode = AppThemeMode.system;
    _currentPalette =
        'Ocean Breeze'; // Changed from 'default' to 'Ocean Breeze'
    _useDynamicTheme =
        false; // Changed to false so it uses the prebuilt Ocean Breeze theme

    // Reset custom colors
    _customPrimaryColor = null;
    _customSecondaryColor = null;
    _customAccentColor = null;

    _updateTheme();
    _saveTheme();
  }

  // ============ GETTERS ============

  AppThemeMode get currentMode => _currentMode;
  String get currentPalette => _currentPalette;
  bool get isDarkMode => _currentMode == AppThemeMode.dark;
  bool get isLightMode => _currentMode == AppThemeMode.light;
  bool get isSystemMode => _currentMode == AppThemeMode.system;
  bool get useDynamicTheme => _useDynamicTheme;

  // Custom colors getters
  Color? get customPrimaryColor => _customPrimaryColor;
  Color? get customSecondaryColor => _customSecondaryColor;
  Color? get customAccentColor => _customAccentColor;

  // ============ AVAILABLE OPTIONS ============

  List<String> get availablePalettes => [
    'Material Light',
    'Material Dark',
    'Dracula',
    'Nord',
    'Gruvbox Dark',
    'Tokyo Night',
    'Monokai',
    'One Dark',
    'Cyberpunk',
    'Ocean Breeze',
    'Forest Green',
    'Sunset Orange',
    'Purple Dreams',
  ];

  List<AppThemeMode> get availableModes => AppThemeMode.values;

  // ============ PRIVATE METHODS ============

  static ThemeData _getInitialTheme() {
    // Start with Ocean Breeze theme as default
    final oceanBreezepalette = PrebuiltThemePalettes.findByName('Ocean Breeze');
    if (oceanBreezepalette != null) {
      return DynamicThemeConfig.generateTheme(
        primaryColor: oceanBreezepalette.primary,
        brightness: Brightness.light,
        secondaryColor: oceanBreezepalette.secondary,
        accentColor: oceanBreezepalette.accent,
        backgroundColor: oceanBreezepalette.background,
        surfaceColor: oceanBreezepalette.surface,
      );
    }

    // Fallback to configuration colors if Ocean Breeze not found
    return DynamicThemeConfig.generateTheme(
      primaryColor: AppThemeConfig.primaryBrand,
      brightness: Brightness.light,
      secondaryColor: AppThemeConfig.secondaryBrand,
      accentColor: AppThemeConfig.accentBrand,
    );
  }

  void _updateTheme() {
    if (_useDynamicTheme) {
      // Use custom colors if available, otherwise fallback to AppThemeConfig
      final brightness = _getBrightness();
      state = DynamicThemeConfig.generateTheme(
        primaryColor: _customPrimaryColor ?? AppThemeConfig.primaryBrand,
        brightness: brightness,
        secondaryColor: _customSecondaryColor ?? AppThemeConfig.secondaryBrand,
        accentColor: _customAccentColor ?? AppThemeConfig.accentBrand,
        backgroundColor: brightness == Brightness.dark
            ? AppThemeConfig.darkBackground
            : AppThemeConfig.lightBackground,
        surfaceColor: brightness == Brightness.dark
            ? AppThemeConfig.darkSurface
            : AppThemeConfig.lightSurface,
      );
    } else {
      // Use prebuilt palette
      final palette = PrebuiltThemePalettes.findByName(_currentPalette);
      if (palette != null) {
        final brightness = _getBrightness();
        state = DynamicThemeConfig.generateTheme(
          primaryColor: palette.primary,
          brightness: brightness,
          secondaryColor: palette.secondary,
          accentColor: palette.accent,
          backgroundColor: palette.background,
          surfaceColor: palette.surface,
        );
      } else {
        // Fallback to default theme
        state = _getBrightness() == Brightness.dark
            ? DarkThemeConfig.theme
            : LightThemeConfig.theme;
      }
    }
  }

  Brightness _getBrightness() {
    switch (_currentMode) {
      case AppThemeMode.light:
        return Brightness.light;
      case AppThemeMode.dark:
        return Brightness.dark;
      case AppThemeMode.system:
        return WidgetsBinding.instance.platformDispatcher.platformBrightness;
    }
  }

  Future<void> _saveTheme() async {
    // Check if SharedPreferences is initialized
    if (!AppSharedPreferences.hasPrefs) return;

    // Save theme mode
    await AppSharedPreferences.saveThemeMode(_currentMode.name);

    // Save palette name
    AppSharedPreferences.saveThemePalette(_currentPalette);

    // Save dynamic theme preference
    await AppSharedPreferences.saveUseDynamicTheme(_useDynamicTheme);

    // Save custom colors if available
    if (_customPrimaryColor != null) {
      await AppSharedPreferences.saveCustomPrimaryColor(
        _customPrimaryColor!.value,
      );
    }
    if (_customSecondaryColor != null) {
      await AppSharedPreferences.saveCustomSecondaryColor(
        _customSecondaryColor!.value,
      );
    }
    if (_customAccentColor != null) {
      await AppSharedPreferences.saveCustomAccentColor(
        _customAccentColor!.value,
      );
    }
  }

  Future<void> _loadSavedTheme() async {
    // Check if SharedPreferences is initialized
    if (!AppSharedPreferences.hasPrefs) return;

    try {
      // Load theme mode
      final savedMode = AppSharedPreferences.getThemeMode();
      if (savedMode != null) {
        _currentMode = AppThemeMode.values.firstWhere(
          (mode) => mode.name == savedMode,
          orElse: () => AppThemeMode.system,
        );
      }

      // Load palette name
      final savedPalette = AppSharedPreferences.getThemePalette();
      if (savedPalette != null) {
        _currentPalette = savedPalette;
      }

      // Load dynamic theme preference
      _useDynamicTheme = AppSharedPreferences.getUseDynamicTheme();

      // Load custom colors
      final primaryColorValue = AppSharedPreferences.getCustomPrimaryColor();
      if (primaryColorValue != null) {
        _customPrimaryColor = Color(primaryColorValue);
      }

      final secondaryColorValue =
          AppSharedPreferences.getCustomSecondaryColor();
      if (secondaryColorValue != null) {
        _customSecondaryColor = Color(secondaryColorValue);
      }

      final accentColorValue = AppSharedPreferences.getCustomAccentColor();
      if (accentColorValue != null) {
        _customAccentColor = Color(accentColorValue);
      }

      // Update theme with loaded preferences
      _updateTheme();
    } catch (e) {
      // If there's an error loading, just use defaults
      _updateTheme();
    }
  }
}

// ============ PROVIDER ============
final themeProvider = StateNotifierProvider<SimpleThemeManager, ThemeData>((
  ref,
) {
  return SimpleThemeManager();
});

// ============ CONVENIENCE PROVIDERS ============
final themeDataProvider = Provider<ThemeData>((ref) {
  return ref.watch(themeProvider);
});

final themeModeProvider = Provider<AppThemeMode>((ref) {
  return ref.read(themeProvider.notifier).currentMode;
});

final isDarkThemeProvider = Provider<bool>((ref) {
  return ref.read(themeProvider.notifier).isDarkMode;
});

// ============ HELPER FUNCTIONS ============

/// Quick function to get theme colors
Map<String, Color> getThemeColors(BuildContext context) {
  final theme = Theme.of(context);
  return {
    'primary': theme.primaryColor,
    'secondary': theme.colorScheme.secondary,
    'background': theme.scaffoldBackgroundColor,
    'surface': theme.cardColor,
    'error': theme.colorScheme.error,
    'onPrimary': theme.colorScheme.onPrimary,
    'onSecondary': theme.colorScheme.onSecondary,
    'onBackground': theme.colorScheme.onBackground,
    'onSurface': theme.colorScheme.onSurface,
    'onError': theme.colorScheme.onError,
  };
}

/// Quick function to check if current theme is dark
bool isDarkTheme(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark;
}
