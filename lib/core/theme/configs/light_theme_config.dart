/// Light Theme Configuration
/// This file defines the complete light theme for the app

part of '../export.dart';

class LightThemeConfig {
  static ThemeData get theme {
    return ThemeData(
      // ============ BRIGHTNESS ============
      brightness: Brightness.light,

      // ============ COLOR SCHEME ============
      colorScheme: const ColorScheme.light(
        primary: ThemeConstants.lightPrimary,
        secondary: ThemeConstants.lightSecondary,
        surface: ThemeConstants.lightSurface,
        background: ThemeConstants.lightBackground,
        error: ThemeConstants.errorColor,
        onPrimary: ThemeConstants.lightOnPrimary,
        onSecondary: ThemeConstants.lightOnSecondary,
        onSurface: ThemeConstants.lightOnSurface,
        onBackground: ThemeConstants.lightOnBackground,
        onError: ThemeConstants.lightOnError,
      ),

      // ============ PRIMARY SWATCH ============
      primarySwatch: _createMaterialColor(ThemeConstants.lightPrimary),
      primaryColor: ThemeConstants.lightPrimary,
      primaryColorLight: ThemeConstants.lightPrimary.withOpacity(0.7),
      primaryColorDark: ThemeConstants.lightPrimary.withOpacity(0.9),

      // ============ ACCENT COLORS ============
      focusColor: ThemeConstants.focusColor,
      hoverColor: ThemeConstants.hoverColor,
      highlightColor: ThemeConstants.highlightColor,
      splashColor: ThemeConstants.splashColor,

      // ============ BACKGROUND COLORS ============
      scaffoldBackgroundColor: ThemeConstants.lightBackground,
      canvasColor: ThemeConstants.lightSurface,
      cardColor: ThemeConstants.lightSurface,
      dialogBackgroundColor: ThemeConstants.lightSurface,

      // ============ DIVIDER & DISABLED ============
      dividerColor: ThemeConstants.dividerColor,
      disabledColor: ThemeConstants.disabledColor,

      // ============ APP BAR THEME ============
      appBarTheme: AppBarTheme(
        backgroundColor: ThemeConstants.lightSurface,
        // backgroundColor: Colors.transparent,
        // backgroundColor: ThemeConstants.lightPrimary,
        foregroundColor: ThemeConstants.lightOnPrimary,
        elevation: ThemeConstants.elevation4,
        centerTitle: true,
        iconTheme: const IconThemeData(
          // color: ThemeConstants.lightOnPrimary,
          color: ThemeConstants.lightPrimary,
        ),
        titleTextStyle: GoogleFonts.poppins(
          color: ThemeConstants.black,
          fontSize: ThemeConstants.fontSizeXXLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
        ),
      ),

      // ============ ELEVATED BUTTON THEME ============
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: ThemeConstants.lightPrimary,
          foregroundColor: ThemeConstants.lightOnPrimary,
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
          foregroundColor: ThemeConstants.lightPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),

      // ============ OUTLINED BUTTON THEME ============
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: ThemeConstants.lightPrimary,
          side: const BorderSide(color: ThemeConstants.lightPrimary),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ThemeConstants.radiusSmall),
          ),
        ),
      ),

      // ============ INPUT DECORATION THEME ============
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: ThemeConstants.lightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusSmall),
          ),
          borderSide: BorderSide(color: ThemeConstants.grey300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusSmall),
          ),
          borderSide: BorderSide(color: ThemeConstants.grey300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(ThemeConstants.radiusSmall),
          ),
          borderSide: BorderSide(color: ThemeConstants.lightPrimary, width: 2),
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
        color: ThemeConstants.lightSurface,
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
        color: ThemeConstants.lightOnBackground,
        size: 24,
      ),

      // ============ TEXT THEME ============
      textTheme: TextTheme(
        // Display styles using secondary font (Poppins)
        displayLarge: GoogleFonts.poppins(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeDisplay,
          fontWeight: ThemeConstants.fontWeightBold,
          height: ThemeConstants.lineHeightTight,
        ),
        displayMedium: GoogleFonts.poppins(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeLargeHeading,
          fontWeight: ThemeConstants.fontWeightBold,
          height: ThemeConstants.lineHeightTight,
        ),
        displaySmall: GoogleFonts.poppins(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeHeading,
          fontWeight: ThemeConstants.fontWeightBold,
          height: ThemeConstants.lineHeightTight,
        ),

        // Headline styles using secondary font (Poppins)
        headlineLarge: GoogleFonts.poppins(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeXXLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
          height: ThemeConstants.lineHeightNormal,
        ),
        headlineMedium: GoogleFonts.poppins(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeXLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
          height: ThemeConstants.lineHeightNormal,
        ),
        headlineSmall: GoogleFonts.poppins(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
          height: ThemeConstants.lineHeightNormal,
        ),

        // Title styles using primary font (Inter)
        titleLarge: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeLarge,
          fontWeight: ThemeConstants.fontWeightSemiBold,
          height: ThemeConstants.lineHeightNormal,
        ),
        titleMedium: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeMedium,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),
        titleSmall: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeSmall,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),

        // Body styles using primary font (Inter)
        bodyLarge: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeLarge,
          fontWeight: ThemeConstants.fontWeightRegular,
          height: ThemeConstants.lineHeightRelaxed,
        ),
        bodyMedium: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeMedium,
          fontWeight: ThemeConstants.fontWeightRegular,
          height: ThemeConstants.lineHeightRelaxed,
        ),
        bodySmall: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeSmall,
          fontWeight: ThemeConstants.fontWeightRegular,
          height: ThemeConstants.lineHeightRelaxed,
        ),

        // Label styles using primary font (Inter)
        labelLarge: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeMedium,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),
        labelMedium: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeSmall,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),
        labelSmall: GoogleFonts.inter(
          color: ThemeConstants.lightOnBackground,
          fontSize: ThemeConstants.fontSizeTiny,
          fontWeight: ThemeConstants.fontWeightMedium,
          height: ThemeConstants.lineHeightNormal,
        ),
      ),

      // ============ BOTTOM NAVIGATION BAR THEME ============
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: ThemeConstants.lightSurface,
        selectedItemColor: ThemeConstants.lightPrimary,
        unselectedItemColor: ThemeConstants.grey600,
        type: BottomNavigationBarType.fixed,
        elevation: ThemeConstants.elevation8,
      ),

      // ============ FLOATING ACTION BUTTON THEME ============
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ThemeConstants.lightPrimary,
        foregroundColor: ThemeConstants.lightOnPrimary,
        elevation: ThemeConstants.elevation6,
      ),

      // ============ SWITCH THEME ============
      switchTheme: SwitchThemeData(
        thumbColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return ThemeConstants.lightPrimary;
          }
          return ThemeConstants.grey400;
        }),
        trackColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return ThemeConstants.lightPrimary.withOpacity(0.5);
          }
          return ThemeConstants.grey300;
        }),
      ),

      // ============ CHECKBOX THEME ============
      checkboxTheme: CheckboxThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return ThemeConstants.lightPrimary;
          }
          return ThemeConstants.transparent;
        }),
        checkColor: MaterialStateProperty.all(ThemeConstants.lightOnPrimary),
      ),

      // ============ RADIO THEME ============
      radioTheme: RadioThemeData(
        fillColor: MaterialStateProperty.resolveWith((states) {
          if (states.contains(MaterialState.selected)) {
            return ThemeConstants.lightPrimary;
          }
          return ThemeConstants.grey600;
        }),
      ),
    );
  }

  // Helper method to create MaterialColor from Color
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
