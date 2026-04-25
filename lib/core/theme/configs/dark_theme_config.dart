part of '../export.dart';

class DarkThemeConfig {
  static ThemeData get theme {
    return ThemeData(
      // ============ BRIGHTNESS ============
      brightness: Brightness.dark,

      // ============ COLOR SCHEME ============
      colorScheme: const ColorScheme.dark(
        primary: ThemeConstants.darkPrimary,
        secondary: ThemeConstants.darkSecondary,
        surface: ThemeConstants.darkSurface,
        background: ThemeConstants.darkBackground,
        error: ThemeConstants.errorColor,
      ),

      // ============ PRIMARY SWATCH ============
      primarySwatch: _createMaterialColor(ThemeConstants.darkPrimary),
      primaryColor: ThemeConstants.darkPrimary,
      primaryColorLight: ThemeConstants.darkPrimary.withValues(alpha: 0.7),
      primaryColorDark: ThemeConstants.darkPrimary.withValues(alpha: 0.9),

      // ============ ACCENT COLORS ============
      focusColor: ThemeConstants.focusColor.withValues(alpha: 0.3),
      hoverColor: ThemeConstants.hoverColor.withValues(alpha: 0.3),
      highlightColor: ThemeConstants.highlightColor.withValues(alpha: 0.3),
      splashColor: ThemeConstants.splashColor.withValues(alpha: 0.3),

      // ============ BACKGROUND COLORS ============
      scaffoldBackgroundColor: ThemeConstants.darkBackground,
      canvasColor: ThemeConstants.darkSurface,
      cardColor: ThemeConstants.darkSurface,
      dialogBackgroundColor: ThemeConstants.darkSurface,
      dialogTheme: const DialogThemeData(
        backgroundColor: ThemeConstants.darkSurface,
        elevation: ThemeConstants.elevation12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusLarge),
          ),
        ),
        titleTextStyle: TextStyle(
          fontFamily: 'Unageo',
          color: ThemeConstants.darkOnSurface,
          fontSize: ThemeConstants.fontSizeXLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
        ),
        contentTextStyle: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnSurface,
          fontSize: ThemeConstants.fontSizeMedium,
          fontWeight: ThemeConstants.fontWeightRegular,
          height: ThemeConstants.lineHeightRelaxed,
        ),
      ),

      // ============ DIVIDER & DISABLED ============
      dividerColor: ThemeConstants.grey700,
      disabledColor: ThemeConstants.grey600,

      // ============ APP BAR THEME ============
      appBarTheme: const AppBarTheme(
        // backgroundColor: ThemeConstants.darkSurface,
        // backgroundColor: Colors.transparent,
        backgroundColor: ThemeConstants.darkSurface,
        foregroundColor: ThemeConstants.darkOnSurface,
        elevation: ThemeConstants.elevation4,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: ThemeConstants.darkPrimary,
          // color: ThemeConstants.darkOnSurface,
        ),
        titleTextStyle: TextStyle(
          fontFamily: 'Unageo',
          color: ThemeConstants.darkOnSurface,
          fontSize: ThemeConstants.fontSizeXXLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
        ),
      ),

      // ============ ELEVATED BUTTON THEME ============
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ThemeConstants.darkPrimary,
          foregroundColor: ThemeConstants.darkOnPrimary,
          elevation: ThemeConstants.elevation2,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThemeConstants.radiusSmall),
          ),
        ),
      ),

      // ============ TEXT BUTTON THEME ============
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ThemeConstants.darkPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),

      // ============ OUTLINED BUTTON THEME ============
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ThemeConstants.darkPrimary,
          side: const BorderSide(color: ThemeConstants.darkPrimary),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThemeConstants.radiusSmall),
          ),
        ),
      ),

      // ============ INPUT DECORATION THEME ============
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: ThemeConstants.darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusSmall),
          ),
          borderSide: BorderSide(color: ThemeConstants.grey700),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusSmall),
          ),
          borderSide: BorderSide(color: ThemeConstants.grey700),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusSmall),
          ),
          borderSide: BorderSide(color: ThemeConstants.darkPrimary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusSmall),
          ),
          borderSide: BorderSide(color: ThemeConstants.errorColor),
        ),
        contentPadding: EdgeInsets.symmetric(
          horizontal: ThemeConstants.spacingMedium,
          vertical: ThemeConstants.spacingMedium,
        ),
      ),

      // ============ CARD THEME ============
      cardTheme: const CardThemeData(
        color: ThemeConstants.darkSurface,
        elevation: ThemeConstants.elevation2,
        margin: EdgeInsets.all(ThemeConstants.spacingSmall),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusMedium),
          ),
        ),
      ),

      // ============ ICON THEME ============
      iconTheme: const IconThemeData(
        color: ThemeConstants.darkOnBackground,
        size: 24,
      ),

      // ============ TEXT THEME ============
      textTheme: const TextTheme(
        // Display styles using Gilroy font
        displayLarge: TextStyle(
          fontFamily: 'Gilroy',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeDisplay,
          fontWeight: ThemeConstants.fontWeightBold,
          height: ThemeConstants.lineHeightTight,
        ),
        displayMedium: TextStyle(
          fontFamily: 'Gilroy',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeLargeHeading,
          fontWeight: ThemeConstants.fontWeightBold,
          height: ThemeConstants.lineHeightTight,
        ),
        displaySmall: TextStyle(
          fontFamily: 'Gilroy',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeHeading,
          fontWeight: ThemeConstants.fontWeightBold,
          height: ThemeConstants.lineHeightTight,
        ),

        // Headline styles using Gilroy font
        headlineLarge: TextStyle(
          fontFamily: 'Gilroy',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeXXLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
          height: ThemeConstants.lineHeightNormal,
        ),
        headlineMedium: TextStyle(
          fontFamily: 'Gilroy',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeXLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
          height: ThemeConstants.lineHeightNormal,
        ),
        headlineSmall: TextStyle(
          fontFamily: 'Gilroy',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
          height: ThemeConstants.lineHeightNormal,
        ),

        // Title styles using ReThink-Sans font
        titleLarge: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
          height: ThemeConstants.lineHeightNormal,
        ),
        titleMedium: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeMedium,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),
        titleSmall: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeSmall,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),

        // Body styles using ReThink-Sans font
        bodyLarge: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeLarge,
          fontWeight: ThemeConstants.fontWeightRegular,
          height: ThemeConstants.lineHeightRelaxed,
        ),
        bodyMedium: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeMedium,
          fontWeight: ThemeConstants.fontWeightRegular,
          height: ThemeConstants.lineHeightRelaxed,
        ),
        bodySmall: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeSmall,
          fontWeight: ThemeConstants.fontWeightRegular,
          height: ThemeConstants.lineHeightRelaxed,
        ),

        // Label styles using ReThink-Sans font
        labelLarge: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeMedium,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),
        labelMedium: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeSmall,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),
        labelSmall: TextStyle(
          fontFamily: 'ReThink-Sans',
          color: ThemeConstants.darkOnBackground,
          fontSize: ThemeConstants.fontSizeTiny,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),
      ),

      // ============ BOTTOM NAVIGATION BAR THEME ============
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: ThemeConstants.darkSurface,
        selectedItemColor: ThemeConstants.darkPrimary,
        unselectedItemColor: ThemeConstants.grey400,
        type: BottomNavigationBarType.fixed,
        elevation: ThemeConstants.elevation8,
      ),

      // ============ FLOATING ACTION BUTTON THEME ============
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ThemeConstants.darkPrimary,
        foregroundColor: ThemeConstants.darkOnPrimary,
        elevation: ThemeConstants.elevation6,
      ),

      // ============ SWITCH THEME ============
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return ThemeConstants.darkPrimary;
          }
          return ThemeConstants.grey600;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return ThemeConstants.darkPrimary.withValues(alpha: 0.5);
          }
          return ThemeConstants.grey700;
        }),
      ),

      // ============ CHECKBOX THEME ============
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return ThemeConstants.darkPrimary;
          }
          return ThemeConstants.transparent;
        }),
        checkColor: WidgetStateProperty.all(ThemeConstants.darkOnPrimary),
      ),

      // ============ RADIO THEME ============
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return ThemeConstants.darkPrimary;
          }
          return ThemeConstants.grey400;
        }),
      ),
    );
  }

  // Helper method to create MaterialColor from Color
  static MaterialColor _createMaterialColor(Color color) {
    final strengths = <double>[.05];
    final swatch = <int, Color>{};
    final r = color.red, g = color.green, b = color.blue;

    for (var i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (final strength in strengths) {
      final ds = 0.5 - strength;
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
