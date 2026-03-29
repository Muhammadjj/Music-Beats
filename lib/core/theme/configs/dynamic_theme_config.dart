/// Dynamic Theme Configuration
/// This file provides dynamic theme generation based on user preferences


part of '../export.dart';


class DynamicThemeConfig {
  /// Generate a custom theme based on primary color and brightness
  static ThemeData generateTheme({
    required Color primaryColor,
    required Brightness brightness,
    Color? secondaryColor,
    Color? accentColor,
    Color? backgroundColor,
    Color? surfaceColor,
  }) {
    final bool isDark = brightness == Brightness.dark;

    // Auto-generate complementary colors if not provided
    final Color finalSecondary =
        secondaryColor ?? _generateSecondaryColor(primaryColor);
    final Color finalAccent = accentColor ?? _generateAccentColor(primaryColor);
    final Color finalBackground =
        backgroundColor ??
        (isDark
            ? ThemeConstants.darkBackground
            : ThemeConstants.lightBackground);
    final Color finalSurface =
        surfaceColor ??
        (isDark ? ThemeConstants.darkSurface : ThemeConstants.lightSurface);

    // Generate text colors based on background
    final Color onPrimary = _getContrastColor(primaryColor);
    final Color onSecondary = _getContrastColor(finalSecondary);
    final Color onBackground = _getContrastColor(finalBackground);
    final Color onSurface = _getContrastColor(finalSurface);
    final Color onError = _getContrastColor(ThemeConstants.errorColor);

    return ThemeData(
      brightness: brightness,

      colorScheme: ColorScheme(
        brightness: brightness,
        primary: primaryColor,
        onPrimary: onPrimary,
        secondary: finalSecondary,
        onSecondary: onSecondary,
        tertiary: finalAccent,
        onTertiary: _getContrastColor(finalAccent),
        error: ThemeConstants.errorColor,
        onError: onError,
        background: finalBackground,
        onBackground: onBackground,
        surface: finalSurface,
        onSurface: onSurface,
      ),

      primarySwatch: _createMaterialColor(primaryColor),
      primaryColor: primaryColor,

      scaffoldBackgroundColor: finalBackground,
      canvasColor: finalSurface,
      cardColor: finalSurface,

      appBarTheme: AppBarTheme(
        // backgroundColor: primaryColor,
        backgroundColor: finalSurface,
        // backgroundColor: Colors.transparent,
        foregroundColor: onPrimary,
        elevation: ThemeConstants.elevation4,
        centerTitle: true,
        iconTheme: IconThemeData(
          
          color: primaryColor,
          // color: onPrimary
          ),
        titleTextStyle: TextStyle(
          color: onPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: onPrimary,
          elevation: ThemeConstants.elevation2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: primaryColor,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: BorderSide(color: primaryColor),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: finalSurface,
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
            color: isDark ? ThemeConstants.grey700 : ThemeConstants.grey300,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(
            color: isDark ? ThemeConstants.grey700 : ThemeConstants.grey300,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: primaryColor, width: 2),
        ),
        errorBorder: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
          borderSide: BorderSide(color: ThemeConstants.errorColor),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),

      cardTheme: CardThemeData(
        color: finalSurface,
        elevation: ThemeConstants.elevation2,
        margin: const EdgeInsets.all(8),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),

      iconTheme: IconThemeData(
        color: onBackground,
        size: 24,
      ),

      textTheme: _generateTextTheme(onBackground),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: finalSurface,
        selectedItemColor: primaryColor,
        unselectedItemColor: isDark
            ? ThemeConstants.grey400
            : ThemeConstants.grey600,
        type: BottomNavigationBarType.fixed,
        elevation: ThemeConstants.elevation8,
      ),

      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: onPrimary,
        elevation: ThemeConstants.elevation6,
      ),

      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primaryColor;
          }
          return isDark ? ThemeConstants.grey600 : ThemeConstants.grey400;
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primaryColor.withOpacity(0.5);
          }
          return isDark ? ThemeConstants.grey700 : ThemeConstants.grey300;
        }),
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primaryColor;
          }
          return ThemeConstants.transparent;
        }),
        checkColor: MaterialStateProperty.all(onPrimary),
      ),

      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return primaryColor;
          }
          return isDark ? ThemeConstants.grey400 : ThemeConstants.grey600;
        }),
      ),
    );
  }

  /// Generate a theme from a seed color using Material You approach
  static ThemeData generateFromSeed({
    required Color seedColor,
    required Brightness brightness,
  }) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        brightness: brightness,
      ),
      useMaterial3: true,
    );
  }

  /// Generate secondary color from primary
  static Color _generateSecondaryColor(Color primary) {
    final HSLColor hsl = HSLColor.fromColor(primary);
    return hsl.withHue((hsl.hue + 180) % 360).toColor();
  }

  /// Generate accent color from primary
  static Color _generateAccentColor(Color primary) {
    final HSLColor hsl = HSLColor.fromColor(primary);
    return hsl.withHue((hsl.hue + 60) % 360).withSaturation(0.8).toColor();
  }

  /// Get contrast color (black or white) based on luminance
  static Color _getContrastColor(Color background) {
    final double luminance = background.computeLuminance();
    return luminance > 0.5 ? ThemeConstants.black : ThemeConstants.white;
  }

  /// Generate text theme with specified color
  static TextTheme _generateTextTheme(Color textColor) {
    return TextTheme(
      displayLarge: TextStyle(
        color: textColor,
        fontSize: 32,
        fontWeight: FontWeight.bold,
      ),
      displayMedium: TextStyle(
        color: textColor,
        fontSize: 28,
        fontWeight: FontWeight.bold,
      ),
      displaySmall: TextStyle(
        color: textColor,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      headlineLarge: TextStyle(
        color: textColor,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      headlineMedium: TextStyle(
        color: textColor,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        color: textColor,
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: textColor,
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: textColor,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      titleSmall: TextStyle(
        color: textColor,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: TextStyle(
        color: textColor,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      bodyMedium: TextStyle(
        color: textColor,
        fontSize: 14,
        fontWeight: FontWeight.normal,
      ),
      bodySmall: TextStyle(
        color: textColor,
        fontSize: 12,
        fontWeight: FontWeight.normal,
      ),
      labelLarge: TextStyle(
        color: textColor,
        fontSize: 14,
        fontWeight: FontWeight.w500,
      ),
      labelMedium: TextStyle(
        color: textColor,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
      labelSmall: TextStyle(
        color: textColor,
        fontSize: 10,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// Helper method to create MaterialColor from Color
  static MaterialColor _createMaterialColor(Color color) {
    List<double> strengths = <double>[.05];
    final Map<int, Color> swatch = <int, Color>{};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (double strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}
