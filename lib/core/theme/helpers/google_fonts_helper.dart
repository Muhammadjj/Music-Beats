/// Google Fonts Helper Utilities
/// This file provides easy access to Google Fonts throughout the application
/// Import this file to use pre-configured Google Fonts with your theme

part of '../export.dart';

class GoogleFontsHelper {
  // ============ FONT FAMILY GETTERS ============

  /// Get primary font family (Inter) - For body text and general content
  static TextStyle get primaryFont => GoogleFonts.inter();

  /// Get secondary font family (Poppins) - For headings and emphasis
  static TextStyle get secondaryFont => GoogleFonts.poppins();

  /// Get accent font family (Playfair Display) - For special elements
  static TextStyle get accentFont => GoogleFonts.playfairDisplay();

  /// Get monospace font family (Fira Code) - For code and technical content
  static TextStyle get monospaceFont => GoogleFonts.firaCode();

  // ============ PRIMARY FONT VARIATIONS ============

  /// Primary font with different weights and sizes
  static TextStyle primaryThin([double? fontSize, Color? color]) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w100,
      );

  static TextStyle primaryLight([double? fontSize, Color? color]) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w300,
      );

  static TextStyle primaryRegular([double? fontSize, Color? color]) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w400,
      );

  static TextStyle primaryMedium([double? fontSize, Color? color]) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w500,
      );

  static TextStyle primarySemiBold([double? fontSize, Color? color]) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w600,
      );

  static TextStyle primaryBold([double? fontSize, Color? color]) =>
      GoogleFonts.inter(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w700,
      );

  // ============ SECONDARY FONT VARIATIONS ============

  /// Secondary font (Poppins) with different weights and sizes
  static TextStyle secondaryLight([double? fontSize, Color? color]) =>
      GoogleFonts.poppins(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w300,
      );

  static TextStyle secondaryRegular([double? fontSize, Color? color]) =>
      GoogleFonts.poppins(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w400,
      );

  static TextStyle secondaryMedium([double? fontSize, Color? color]) =>
      GoogleFonts.poppins(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w500,
      );

  static TextStyle secondarySemiBold([double? fontSize, Color? color]) =>
      GoogleFonts.poppins(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w600,
      );

  static TextStyle secondaryBold([double? fontSize, Color? color]) =>
      GoogleFonts.poppins(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w700,
      );

  // ============ ACCENT FONT VARIATIONS ============

  /// Accent font (Playfair Display) for special elements
  static TextStyle accentRegular([double? fontSize, Color? color]) =>
      GoogleFonts.playfairDisplay(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w400,
      );

  static TextStyle accentMedium([double? fontSize, Color? color]) =>
      GoogleFonts.playfairDisplay(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w500,
      );

  static TextStyle accentSemiBold([double? fontSize, Color? color]) =>
      GoogleFonts.playfairDisplay(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w600,
      );

  static TextStyle accentBold([double? fontSize, Color? color]) =>
      GoogleFonts.playfairDisplay(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w700,
      );

  // ============ MONOSPACE FONT VARIATIONS ============

  /// Monospace font (Fira Code) for code and technical content
  static TextStyle monoRegular([double? fontSize, Color? color]) =>
      GoogleFonts.firaCode(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w400,
      );

  static TextStyle monoMedium([double? fontSize, Color? color]) =>
      GoogleFonts.firaCode(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w500,
      );

  static TextStyle monoBold([double? fontSize, Color? color]) =>
      GoogleFonts.firaCode(
        fontSize: fontSize,
        color: color,
        fontWeight: FontWeight.w700,
      );

  // ============ PREDEFINED TEXT STYLES ============

  /// Display text style - for hero sections
  static TextStyle get displayLarge => GoogleFonts.poppins(
    fontSize: ThemeConstants.fontSizeDisplay,
    fontWeight: FontWeight.w700,
  );

  /// Large heading text style - for page titles
  static TextStyle get headingLarge => GoogleFonts.poppins(
    fontSize: ThemeConstants.fontSizeLargeHeading,
    fontWeight: FontWeight.w600,
  );

  /// Medium heading text style - for section titles
  static TextStyle get headingMedium => GoogleFonts.poppins(
    fontSize: ThemeConstants.fontSizeHeading,
    fontWeight: FontWeight.w600,
  );

  /// Small heading text style - for subsections
  static TextStyle get headingSmall => GoogleFonts.poppins(
    fontSize: ThemeConstants.fontSizeXXLarge,
    fontWeight: FontWeight.w500,
  );

  /// Body text style - for regular content
  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: ThemeConstants.fontSizeLarge,
    fontWeight: FontWeight.w400,
  );

  /// Medium body text style
  static TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: ThemeConstants.fontSizeMedium,
    fontWeight: FontWeight.w400,
  );

  /// Small body text style
  static TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: ThemeConstants.fontSizeSmall,
    fontWeight: FontWeight.w400,
  );

  /// Caption text style - for helper text
  static TextStyle get caption => GoogleFonts.inter(
    fontSize: ThemeConstants.fontSizeTiny,
    fontWeight: FontWeight.w400,
  );

  /// Button text style
  static TextStyle get button => GoogleFonts.inter(
    fontSize: ThemeConstants.fontSizeMedium,
    fontWeight: FontWeight.w500,
  );

  /// Label text style
  static TextStyle get label => GoogleFonts.inter(
    fontSize: ThemeConstants.fontSizeSmall,
    fontWeight: FontWeight.w500,
  );

  // ============ UTILITY METHODS ============

  /// Get text style with custom font family
  static TextStyle customFont({
    required String fontFamily,
    double? fontSize,
    FontWeight? fontWeight,
    Color? color,
    double? height,
    double? letterSpacing,
  }) {
    switch (fontFamily.toLowerCase()) {
      case 'inter':
        return GoogleFonts.inter(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          height: height,
          letterSpacing: letterSpacing,
        );
      case 'poppins':
        return GoogleFonts.poppins(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          height: height,
          letterSpacing: letterSpacing,
        );
      case 'playfair display':
        return GoogleFonts.playfairDisplay(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          height: height,
          letterSpacing: letterSpacing,
        );
      case 'fira code':
        return GoogleFonts.firaCode(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          height: height,
          letterSpacing: letterSpacing,
        );
      default:
        return GoogleFonts.inter(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          height: height,
          letterSpacing: letterSpacing,
        );
    }
  }
}

/// Extension to easily access Google Fonts in any widget
extension GoogleFontsExtension on BuildContext {
  /// Get primary font (Inter)
  TextStyle get primaryFont => GoogleFontsHelper.primaryFont;

  /// Get secondary font (Poppins)
  TextStyle get secondaryFont => GoogleFontsHelper.secondaryFont;

  /// Get accent font (Playfair Display)
  TextStyle get accentFont => GoogleFontsHelper.accentFont;

  /// Get monospace font (Fira Code)
  TextStyle get monospaceFont => GoogleFontsHelper.monospaceFont;

  /// Get display text style
  TextStyle get displayLarge => GoogleFontsHelper.displayLarge;

  /// Get large heading text style
  TextStyle get headingLarge => GoogleFontsHelper.headingLarge;

  /// Get medium heading text style
  TextStyle get headingMedium => GoogleFontsHelper.headingMedium;

  /// Get small heading text style
  TextStyle get headingSmall => GoogleFontsHelper.headingSmall;
}
