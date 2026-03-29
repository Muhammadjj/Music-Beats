/// Theme Constants
/// This file contains all the base color constants used throughout the app
/// Change colors here to customize the entire app theme

part of '../export.dart';

class ThemeConstants {
  // ============ PRIMARY BRAND COLORS ============
  // Main brand identity colors - change these to rebrand the app
  static const Color primaryColor = AppThemeConfig.primaryBrand;
  static const Color secondaryColor = AppThemeConfig.secondaryBrand;
  static const Color accentColor = AppThemeConfig.accentBrand;
  static const Color errorColor = AppThemeConfig.errorColor;
  static const Color warningColor = AppThemeConfig.warningColor;
  static const Color successColor = AppThemeConfig.successColor;
  static const Color infoColor = AppThemeConfig.infoColor;

  // ============ LIGHT THEME COLORS ============
  static const Color lightPrimary = AppThemeConfig.primaryBrand;
  static const Color lightSecondary = Color(0xFF757575);
  static const Color lightBackground = AppThemeConfig.lightBackground;
  static const Color lightSurface = AppThemeConfig.lightSurface;
  static const Color lightOnPrimary = Color(0xFFFFFFFF);
  static const Color lightOnSecondary = Color(0xFFFFFFFF);
  static const Color lightOnBackground = AppThemeConfig.lightOnBackground;
  static const Color lightOnSurface = AppThemeConfig.lightOnSurface;
  static const Color lightOnError = Color(0xFFFFFFFF);

  // ============ DARK THEME COLORS ============
  static const Color darkPrimary = AppThemeConfig.primaryBrand;
  static const Color darkSecondary = Color(0xFFBDBDBD);
  static const Color darkBackground = AppThemeConfig.darkBackground;
  static const Color darkSurface = AppThemeConfig.darkSurface;
  static const Color darkOnPrimary = Color(0xFF000000);
  static const Color darkOnSecondary = Color(0xFF000000);
  static const Color darkOnBackground = AppThemeConfig.darkOnBackground;
  static const Color darkOnSurface = AppThemeConfig.darkOnSurface;
  static const Color darkOnError = Color(0xFF000000);

  // ============ NEUTRAL COLORS ============
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  // Grey Scale
  static const Color grey50 = Color(0xFFFAFAFA);
  static const Color grey100 = Color(0xFFF5F5F5);
  static const Color grey200 = Color(0xFFEEEEEE);
  static const Color grey300 = Color(0xFFE0E0E0);
  static const Color grey400 = Color(0xFFBDBDBD);
  static const Color grey500 = Color(0xFF9E9E9E);
  static const Color grey600 = Color(0xFF757575);
  static const Color grey700 = Color(0xFF616161);
  static const Color grey800 = Color(0xFF424242);
  static const Color grey900 = Color(0xFF212121);

  // ============ SEMANTIC COLORS ============
  // Used for specific UI states
  static const Color dividerColor = Color(0xFFE0E0E0);
  static const Color disabledColor = Color(0xFF9E9E9E);
  static const Color focusColor = Color(0x1F000000);
  static const Color hoverColor = Color(0x0A000000);
  static const Color highlightColor = Color(0x1F000000);
  static const Color splashColor = Color(0x1F000000);

  // ============  COLORS RED ============
  static const Color kRed50 = Color(0xFFFFEBEE);
  static const Color kRed100 = Color(0xFFFFCDD2);
  static const Color kRed200 = Color(0xFFEF9A9A);
  static const Color kRed300 = Color(0xFFE57373);
  static const Color kRed400 = Color(0xFFEF5350);
  static const Color kRed500 = Color(0xFFF44336);
  static const Color kRed600 = Color(0xFFE53935);
  static const Color kRed700 = Color(0xFFD32F2F);
  static const Color kRed800 = Color(0xFFC62828);
  static const Color kRed900 = Color(0xFFB71C1C);
  static const Color kRed = Colors.red;
  // ============ GRADIENTS ============
  static const Gradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryColor, accentColor],
  );

  static const Gradient darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF1A1A1A), Color(0xFF0E0E0E)],
  );

  // ============ OPACITY LEVELS ============
  static const double opacityDisabled = AppThemeConfig.opacityDisabled;
  static const double opacityMedium = AppThemeConfig.opacityMedium;
  static const double opacityHigh = AppThemeConfig.opacityHigh;

  // ============ ELEVATION LEVELS ============
  static const double elevation0 = AppThemeConfig.elevationNone;
  static const double elevation1 = 1;
  static const double elevation2 = AppThemeConfig.elevationLow;
  static const double elevation4 = AppThemeConfig.elevationMedium;
  static const double elevation6 = 6;
  static const double elevation8 = AppThemeConfig.elevationHigh;
  static const double elevation12 = 12;
  static const double elevation16 = AppThemeConfig.elevationVeryHigh;
  static const double elevation24 = 24;

  // ============ BORDER RADIUS ============
  static const double radiusSmall = AppThemeConfig.radiusSmall;
  static const double radiusMedium = AppThemeConfig.radiusMedium;
  static const double radiusLarge = AppThemeConfig.radiusLarge;
  static const double radiusXLarge = AppThemeConfig.radiusXLarge;

  // ============ SPACING ============
  static const double spacingSmall = AppThemeConfig.spacingSmall;
  static const double spacingMedium = AppThemeConfig.spacingMedium;
  static const double spacingLarge = AppThemeConfig.spacingLarge;
  static const double spacingXLarge = AppThemeConfig.spacingXLarge;

  // ============ FONT FAMILIES (GOOGLE FONTS) ============
  /// Primary font family for body text and general content
  static const String primaryFontFamily = AppThemeConfig.primaryFontFamily;

  /// Secondary font family for headings and emphasis
  static const String secondaryFontFamily = AppThemeConfig.secondaryFontFamily;

  /// Accent font family for special elements like logos, branding
  static const String accentFontFamily = AppThemeConfig.accentFontFamily;

  /// Monospace font family for code and technical content
  static const String monospaceFontFamily = AppThemeConfig.monospaceFontFamily;

  // ============ FONT WEIGHTS ============
  static const FontWeight fontWeightThin = FontWeight.w100;
  static const FontWeight fontWeightExtraLight = FontWeight.w200;
  static const FontWeight fontWeightLight = FontWeight.w300;
  static const FontWeight fontWeightRegular = FontWeight.w400;
  static const FontWeight fontWeightMedium = FontWeight.w500;
  static const FontWeight fontWeightSemiBold = FontWeight.w600;
  static const FontWeight fontWeightBold = FontWeight.w700;
  static const FontWeight fontWeightExtraBold = FontWeight.w800;
  static const FontWeight fontWeightBlack = FontWeight.w900;

  // ============ FONT SIZES ============
  static const double fontSizeTiny = AppThemeConfig.fontSizeTiny;
  static const double fontSizeSmall = AppThemeConfig.fontSizeSmall;
  static const double fontSizeMedium = AppThemeConfig.fontSizeMedium;
  static const double fontSizeLarge = AppThemeConfig.fontSizeLarge;
  static const double fontSizeXLarge = AppThemeConfig.fontSizeXLarge;
  static const double fontSizeXXLarge = AppThemeConfig.fontSizeXXLarge;
  static const double fontSizeHeading = AppThemeConfig.fontSizeHeading;
  static const double fontSizeLargeHeading =
      AppThemeConfig.fontSizeLargeHeading;
  static const double fontSizeDisplay = AppThemeConfig.fontSizeDisplay;

  // ============ LINE HEIGHTS ============
  static const double lineHeightTight = 1.2;
  static const double lineHeightNormal = 1.4;
  static const double lineHeightRelaxed = 1.6;
  static const double lineHeightLoose = 1.8;
}
