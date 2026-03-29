/// Centralized App Theme Configuration
/// This is the single source of truth for all theme-related settings
///
/// Change values here to modify the entire app's appearance
/// All components and screens will automatically use these values

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemeConfig {
  // ============ BRAND COLORS ============
  /// Primary brand color - Main color of your app
  static const Color primaryBrand = Color(0xFF0077BE);
  // static const Color primaryBrand = Color(0xFFED2227);
  // static const Color primaryBrand = Color(0xFFFF7F7F);

  /// Secondary brand color - Accent color
  static const Color secondaryBrand = Color(0xFFCD282A);
  static const Color border = Color(
    0xFFE0E0E0,
  );

  /// Accent/Tertiary color - For highlights and call-to-action
  static const Color accentBrand = Color(0xFF8FCC40);

  // ============ SEMANTIC COLORS ============
  static const Color errorColor = Color(0xFFED2227);
  static const Color warningColor = Color(0xFFFF9800);
  static const Color successColor = Color(0xFF8FCC40);
  static const Color infoColor = Color(0xFF2196F3);

  // ============ EXTENDED PALETTE COLORS ============
  /// Additional colors from the design palette
  static const Color neutralGrey1 = Color(0xFF979793);
  static const Color neutralGrey2 = Color(0xFFB6B6B6);
  static const Color neutralGrey3 = Color(0xFFC7C7C7);
  static const Color accentGreen = Color(0xFF8FCC40);
  static const Color pinkTint = Color(0xFFFFEFEF);
  static const Color darkCharcoal = Color(0xFF505750);

  // ============ LIGHT THEME COLORS ============
  static const Color lightBackground = Color(0xFFF5F5F5);
  static const Color lightSurface = Color(0xFFFFF5F5);
  // static const Color lightSurface = Color(0xFFFAF5F5);
  static const Color lightOnBackground = Color(0xFF333333);
  static const Color lightOnSurface = Color(0xFF333333);

  // ============ DARK THEME COLORS ============
  static const Color darkBackground = Color(0xFF333333);
  static const Color darkSurface = Color(0xFF505750);
  static const Color darkOnBackground = Color(0xFFFFFFFF);
  static const Color darkOnSurface = Color(0xFFFFFFFF);

  // ============ BORDER RADIUS CONFIGURATION ============
  /// Small border radius for buttons, chips, etc.
  static const double radiusSmall = 8.0;

  /// Medium border radius for cards, containers
  static const double radiusMedium = 12.0;

  /// Large border radius for dialogs, sheets
  static const double radiusLarge = 16.0;

  /// Extra large border radius for special elements
  static const double radiusXLarge = 24.0;

  /// Circular radius - for fully rounded elements
  static const double radiusCircular = 999.0;

  // ============ SPACING CONFIGURATION ============
  /// Tiny spacing (4px)
  static const double spacingTiny = 4.0;

  /// Small spacing (8px)
  static const double spacingSmall = 8.0;

  /// Medium spacing (16px)
  static const double spacingMedium = 16.0;

  /// Large spacing (24px)
  static const double spacingLarge = 24.0;

  /// Extra large spacing (32px)
  static const double spacingXLarge = 32.0;

  /// XXL spacing (48px)
  static const double spacingXXLarge = 48.0;

  // ============ ELEVATION CONFIGURATION ============
  static const double elevationNone = 0.0;
  static const double elevationLow = 2.0;
  static const double elevationMedium = 4.0;
  static const double elevationHigh = 8.0;
  static const double elevationVeryHigh = 16.0;

  // ============ FONT FAMILIES (GOOGLE FONTS) ============
  /// Primary font family for body text and general content
  /// Popular options: 'Roboto', 'Inter', 'Open Sans', 'Lato', 'Nunito Sans'
  static const String primaryFontFamily = 'Roboto';

  /// Secondary font family for headings and emphasis
  /// Popular options: 'Poppins', 'Montserrat', 'Raleway', 'Work Sans', 'Source Sans Pro'
  static const String secondaryFontFamily = 'Poppins';

  /// Accent font family for special elements like logos, branding
  /// Popular options: 'Playfair Display', 'Merriweather', 'Lora', 'Dancing Script'
  static const String accentFontFamily = 'Playfair Display';

  /// Monospace font family for code and technical content
  /// Popular options: 'Fira Code', 'Source Code Pro', 'JetBrains Mono', 'Inconsolata'
  static const String monospaceFontFamily = 'Fira Code';

  // ============ FONT WEIGHTS (lightweight tokens) ============
  static const FontWeight fontWeightRegular = FontWeight.w400;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemiBold = FontWeight.w600;
  static const FontWeight fontWeightBold = FontWeight.w700;

  // ============ FONT SIZES ============
  /// Tiny font size (10px) - for fine print, captions
  static const double fontSizeTiny = 10.0;

  /// Small font size (12px) - for labels, helper text
  static const double fontSizeSmall = 12.0;

  /// Medium font size (14px) - for body text
  static const double fontSizeMedium = 14.0;

  /// Large font size (16px) - for emphasized body text
  static const double fontSizeLarge = 16.0;

  /// Extra large font size (18px) - for subtitles
  static const double fontSizeXLarge = 18.0;

  /// XX Large font size (20px) - for titles
  static const double fontSizeXXLarge = 20.0;

  /// Heading font size (24px) - for section headings
  static const double fontSizeHeading = 24.0;

  /// Large heading font size (28px) - for page headings
  static const double fontSizeLargeHeading = 28.0;

  /// Display font size (32px) - for hero text
  static const double fontSizeDisplay = 32.0;

  // ============ TYPOGRAPHY LINE-HEIGHT MULTIPLIERS ============
  /// These convert the pixel line-heights from the spec to Flutter `height` multipliers
  /// Example: 24px font with 32px line-height => 32 / 24 = 1.333
  static const double lh133 = 1.333; // 32/24, 24/18, 16/12 etc
  static const double lh138 = 1.375; // 22/16
  static const double lh143 = 1.429; // 20/14
  static const double lh129 = 1.286; // 18/14
  static const double lh150 = 1.5; // 18/12

  // ============ ICON SIZES ============
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeXLarge = 48.0;

  // ============ OPACITY LEVELS ============
  static const double opacityDisabled = 0.38;
  static const double opacityMedium = 0.60;
  static const double opacityHigh = 0.87;
  static const double opacityFull = 1.0;

  // ============ ANIMATION DURATIONS ============
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // ============ HELPER GETTERS FOR BORDER RADIUS ============
  static BorderRadius get borderRadiusSmall =>
      BorderRadius.circular(radiusSmall);
  static BorderRadius get borderRadiusMedium =>
      BorderRadius.circular(radiusMedium);
  static BorderRadius get borderRadiusLarge =>
      BorderRadius.circular(radiusLarge);
  static BorderRadius get borderRadiusXLarge =>
      BorderRadius.circular(radiusXLarge);
  static BorderRadius get borderRadiusCircular =>
      BorderRadius.circular(radiusCircular);

  // ============ HELPER GETTERS FOR SPACING ============
  static EdgeInsets get paddingTiny => const EdgeInsets.all(spacingTiny);
  static EdgeInsets get paddingSmall => const EdgeInsets.all(spacingSmall);
  static EdgeInsets get paddingMedium => const EdgeInsets.all(spacingMedium);
  static EdgeInsets get paddingLarge => const EdgeInsets.all(spacingLarge);
  static EdgeInsets get paddingXLarge => const EdgeInsets.all(spacingXLarge);

  // Horizontal padding helpers
  static EdgeInsets get paddingHorizontalSmall =>
      const EdgeInsets.symmetric(horizontal: spacingSmall);
  static EdgeInsets get paddingHorizontalMedium =>
      const EdgeInsets.symmetric(horizontal: spacingMedium);
  static EdgeInsets get paddingHorizontalLarge =>
      const EdgeInsets.symmetric(horizontal: spacingLarge);

  // Vertical padding helpers
  static EdgeInsets get paddingVerticalSmall =>
      const EdgeInsets.symmetric(vertical: spacingSmall);
  static EdgeInsets get paddingVerticalMedium =>
      const EdgeInsets.symmetric(vertical: spacingMedium);
  static EdgeInsets get paddingVerticalLarge =>
      const EdgeInsets.symmetric(vertical: spacingLarge);

  // ============ BUTTON CONFIGURATION ============
  static const double buttonHeight = 48.0;
  static const double buttonHeightSmall = 36.0;
  static const double buttonHeightLarge = 56.0;

  // ============ INPUT FIELD CONFIGURATION ============
  static const double inputHeight = 48.0;
  static const double inputBorderWidth = 1.0;

  // ============ APP BAR CONFIGURATION ============
  static const double appBarHeight = 56.0;
  static const double appBarElevation = elevationMedium;

  // ============ BOTTOM NAVIGATION CONFIGURATION ============
  static const double bottomNavHeight = 80.0;
  static const double bottomNavElevation = elevationHigh;

  // ============ CARD CONFIGURATION ============
  static const double cardElevation = elevationLow;
  static BorderRadius get cardBorderRadius => borderRadiusMedium;

  // ============ DIALOG CONFIGURATION ============
  static BorderRadius get dialogBorderRadius => borderRadiusLarge;
  static const double dialogElevation = elevationVeryHigh;

  // ============ THEME BEHAVIOR SETTINGS ============
  /// Default theme mode when app starts
  /// Options: 'light', 'dark', 'system'
  static const String defaultThemeMode = 'system';

  /// Whether to use Material 3 design system
  static const bool useMaterial3 = true;

  /// Whether to use dynamic colors (if supported by system)
  static const bool useDynamicColors = true;
}

/// Typography scale based on the provided spec (H1–H5, Body1–Body4)
/// Uses the declared font families to stay framework-agnostic (no GoogleFonts dependency here)
class AppTypography {
  const AppTypography._();

  // Headings (secondary font)
  static TextStyle h1 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightSemiBold,
    fontSize: AppThemeConfig.fontSizeHeading, // 24
    height: AppThemeConfig.lh133, // 32
  );
  static TextStyle h2 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightMedium,
    fontSize: AppThemeConfig.fontSizeXLarge, // 18
    height: AppThemeConfig.lh133, // 24
  );
  static TextStyle h3 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightMedium,
    fontSize: AppThemeConfig.fontSizeLarge, // 16
    height: AppThemeConfig.lh138, // 22
  );
  static TextStyle h4 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightBold,
    fontSize: AppThemeConfig.fontSizeMedium, // 14
    height: AppThemeConfig.lh143, // 20
  );
  static TextStyle h5 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightSemiBold,
    fontSize: AppThemeConfig.fontSizeSmall, // 12
    height: AppThemeConfig.lh133, // 16
  );

  // Body (primary font)
  static TextStyle body1 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightRegular,
    fontSize: AppThemeConfig.fontSizeLarge, // 16
    height: AppThemeConfig.lh138, // 22
  );
  static TextStyle body2 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightRegular,
    fontSize: AppThemeConfig.fontSizeMedium, // 14
    height: AppThemeConfig.lh129, // 18
  );
  static TextStyle body3 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightRegular,
    fontSize: AppThemeConfig.fontSizeSmall, // 12
    height: AppThemeConfig.lh150, // 18
  );
  static TextStyle body4 = GoogleFonts.roboto(
    fontWeight: AppThemeConfig.fontWeightRegular,
    fontSize: AppThemeConfig.fontSizeTiny, // 14
    height: AppThemeConfig.lh143, // 20
  );
}

/// Extensions to easily access typography and tokens from any widget
extension AppTypographyExtension on BuildContext {
  TextStyle get h1 =>
      AppTypography.h1.copyWith(color: Theme.of(this).colorScheme.onBackground);
  TextStyle get h2 =>
      AppTypography.h2.copyWith(color: Theme.of(this).colorScheme.onBackground);
  TextStyle get h3 =>
      AppTypography.h3.copyWith(color: Theme.of(this).colorScheme.onBackground);
  TextStyle get h4 =>
      AppTypography.h4.copyWith(color: Theme.of(this).colorScheme.onBackground);
  TextStyle get h5 =>
      AppTypography.h5.copyWith(color: Theme.of(this).colorScheme.onBackground);

  TextStyle get body1 => AppTypography.body1.copyWith(
        color: Theme.of(this).colorScheme.onBackground,
      );
  TextStyle get body2 => AppTypography.body2.copyWith(
        color: Theme.of(this).colorScheme.onBackground,
      );
  TextStyle get body3 => AppTypography.body3.copyWith(
        color: Theme.of(this).colorScheme.onBackground,
      );
  TextStyle get body4 => AppTypography.body4.copyWith(
        color: Theme.of(this).colorScheme.onBackground,
      );
}

/// Extension to easily access theme config values in any widget
extension AppThemeConfigExtension on BuildContext {
  /// Get border radius small
  BorderRadius get radiusSmall => AppThemeConfig.borderRadiusSmall;

  /// Get border radius medium
  BorderRadius get radiusMedium => AppThemeConfig.borderRadiusMedium;

  /// Get border radius large
  BorderRadius get radiusLarge => AppThemeConfig.borderRadiusLarge;

  /// Get padding medium
  EdgeInsets get paddingMedium => AppThemeConfig.paddingMedium;

  /// Get spacing medium
  double get spacingMedium => AppThemeConfig.spacingMedium;
}
