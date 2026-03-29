/// Pre-built Theme Palettes
/// This file contains popular theme color palettes that users can apply instantly

part of '../export.dart';

class ThemePalette {
  const ThemePalette({
    required this.name,
    required this.description,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.background,
    required this.surface,
    required this.error,
    required this.warning,
    required this.success,
    required this.info,
    this.isDark = false,
  });
  final String name;
  final String description;
  final Color primary;
  final Color secondary;
  final Color accent;
  final Color background;
  final Color surface;
  final Color error;
  final Color warning;
  final Color success;
  final Color info;
  final bool isDark;

  ThemePalette copyWith({
    String? name,
    String? description,
    Color? primary,
    Color? secondary,
    Color? accent,
    Color? background,
    Color? surface,
    Color? error,
    Color? warning,
    Color? success,
    Color? info,
    bool? isDark,
  }) {
    return ThemePalette(
      name: name ?? this.name,
      description: description ?? this.description,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      accent: accent ?? this.accent,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      error: error ?? this.error,
      warning: warning ?? this.warning,
      success: success ?? this.success,
      info: info ?? this.info,
      isDark: isDark ?? this.isDark,
    );
  }
}

class PrebuiltThemePalettes {
  // ============ LIGHT THEMES ============

  /// Default Material Design Light Theme
  static const ThemePalette materialLight = ThemePalette(
    name: 'Material Light',
    description: 'Google Material Design light theme',
    primary: Color(0xFF6200EE),
    secondary: Color(0xFF03DAC6),
    accent: Color(0xFF018786),
    background: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFFFF),
    error: Color(0xFFB00020),
    warning: Color(0xFFFF9800),
    success: Color(0xFF4CAF50),
    info: Color(0xFF2196F3),
  );

  /// Ocean Breeze Light Theme
  static const ThemePalette oceanLight = ThemePalette(
    name: 'Ocean Breeze',
    description: 'Calming ocean-inspired light theme',
    primary: Color(0xFF0077BE),
    secondary: Color(0xFF00A8CC),
    accent: Color(0xFF00D4FF),
    background: Color(0xFFF0F8FF),
    surface: Color(0xFFFFFFFF),
    error: Color(0xFFE74C3C),
    warning: Color(0xFFF39C12),
    success: Color(0xFF27AE60),
    info: Color(0xFF3498DB),
  );

  /// Forest Green Light Theme
  static const ThemePalette forestLight = ThemePalette(
    name: 'Forest Green',
    description: 'Nature-inspired green light theme',
    primary: Color(0xFF2E7D32),
    secondary: Color(0xFF4CAF50),
    accent: Color(0xFF8BC34A),
    background: Color(0xFFF1F8E9),
    surface: Color(0xFFFFFFFF),
    error: Color(0xFFD32F2F),
    warning: Color(0xFFFF9800),
    success: Color(0xFF388E3C),
    info: Color(0xFF1976D2),
  );

  /// Sunset Orange Light Theme
  static const ThemePalette sunsetLight = ThemePalette(
    name: 'Sunset Orange',
    description: 'Warm sunset-inspired light theme',
    primary: Color(0xFFFF6B35),
    secondary: Color(0xFFF7931E),
    accent: Color(0xFFFFD23F),
    background: Color(0xFFFFF8F0),
    surface: Color(0xFFFFFFFF),
    error: Color(0xFFE53E3E),
    warning: Color(0xFFED8936),
    success: Color(0xFF38A169),
    info: Color(0xFF3182CE),
  );

  /// Purple Dreams Light Theme
  static const ThemePalette purpleLight = ThemePalette(
    name: 'Purple Dreams',
    description: 'Elegant purple light theme',
    primary: Color(0xFF7B1FA2),
    secondary: Color(0xFF9C27B0),
    accent: Color(0xFFE1BEE7),
    background: Color(0xFFF3E5F5),
    surface: Color(0xFFFFFFFF),
    error: Color(0xFFD32F2F),
    warning: Color(0xFFFF9800),
    success: Color(0xFF388E3C),
    info: Color(0xFF1976D2),
  );

  // ============ DARK THEMES ============

  /// Default Material Design Dark Theme
  static const ThemePalette materialDark = ThemePalette(
    name: 'Material Dark',
    description: 'Google Material Design dark theme',
    primary: Color(0xFFBB86FC),
    secondary: Color(0xFF03DAC6),
    accent: Color(0xFF03DAC6),
    background: Color(0xFF121212),
    surface: Color(0xFF1E1E1E),
    error: Color(0xFFCF6679),
    warning: Color(0xFFFFB74D),
    success: Color(0xFF81C784),
    info: Color(0xFF64B5F6),
    isDark: true,
  );

  /// Dracula Theme (Popular among developers)
  static const ThemePalette dracula = ThemePalette(
    name: 'Dracula',
    description: 'Popular dark theme for developers',
    primary: Color(0xFFBD93F9),
    secondary: Color(0xFF8BE9FD),
    accent: Color(0xFF50FA7B),
    background: Color(0xFF282A36),
    surface: Color(0xFF44475A),
    error: Color(0xFFFF5555),
    warning: Color(0xFFFFB86C),
    success: Color(0xFF50FA7B),
    info: Color(0xFF8BE9FD),
    isDark: true,
  );

  /// Nord Theme (Cool colors)
  static const ThemePalette nord = ThemePalette(
    name: 'Nord',
    description: 'Arctic, north-bluish color palette',
    primary: Color(0xFF88C0D0),
    secondary: Color(0xFF81A1C1),
    accent: Color(0xFF5E81AC),
    background: Color(0xFF2E3440),
    surface: Color(0xFF3B4252),
    error: Color(0xFFBF616A),
    warning: Color(0xFFEBCB8B),
    success: Color(0xFFA3BE8C),
    info: Color(0xFF88C0D0),
    isDark: true,
  );

  /// Gruvbox Dark Theme
  static const ThemePalette gruvboxDark = ThemePalette(
    name: 'Gruvbox Dark',
    description: 'Retro groove dark theme',
    primary: Color(0xFFEBDBB2),
    secondary: Color(0xFFD5C4A1),
    accent: Color(0xFFFE8019),
    background: Color(0xFF282828),
    surface: Color(0xFF3C3836),
    error: Color(0xFFCC241D),
    warning: Color(0xFFD79921),
    success: Color(0xFF98971A),
    info: Color(0xFF458588),
    isDark: true,
  );

  /// Tokyo Night Theme
  static const ThemePalette tokyoNight = ThemePalette(
    name: 'Tokyo Night',
    description: 'Dark theme inspired by Tokyo at night',
    primary: Color(0xFF7AA2F7),
    secondary: Color(0xFF9ECE6A),
    accent: Color(0xFFBB9AF7),
    background: Color(0xFF1A1B26),
    surface: Color(0xFF24283B),
    error: Color(0xFFF7768E),
    warning: Color(0xFFE0AF68),
    success: Color(0xFF9ECE6A),
    info: Color(0xFF7DCFFF),
    isDark: true,
  );

  /// Monokai Theme
  static const ThemePalette monokai = ThemePalette(
    name: 'Monokai',
    description: 'Classic dark theme with vibrant colors',
    primary: Color(0xFFF92672),
    secondary: Color(0xFFA6E22E),
    accent: Color(0xFFAE81FF),
    background: Color(0xFF272822),
    surface: Color(0xFF383830),
    error: Color(0xFFF92672),
    warning: Color(0xFFFD971F),
    success: Color(0xFFA6E22E),
    info: Color(0xFF66D9EF),
    isDark: true,
  );

  /// One Dark Theme
  static const ThemePalette oneDark = ThemePalette(
    name: 'One Dark',
    description: 'Popular dark theme from Atom editor',
    primary: Color(0xFF61AFEF),
    secondary: Color(0xFF98C379),
    accent: Color(0xFFC678DD),
    background: Color(0xFF282C34),
    surface: Color(0xFF3E4451),
    error: Color(0xFFE06C75),
    warning: Color(0xFFE5C07B),
    success: Color(0xFF98C379),
    info: Color(0xFF56B6C2),
    isDark: true,
  );

  /// Cyberpunk Theme
  static const ThemePalette cyberpunk = ThemePalette(
    name: 'Cyberpunk',
    description: 'Futuristic neon-inspired dark theme',
    primary: Color(0xFF00FF88),
    secondary: Color(0xFFFF0080),
    accent: Color(0xFF00FFFF),
    background: Color(0xFF0A0A0A),
    surface: Color(0xFF1A1A1A),
    error: Color(0xFFFF0040),
    warning: Color(0xFFFFFF00),
    success: Color(0xFF00FF88),
    info: Color(0xFF0080FF),
    isDark: true,
  );

  // ============ UTILITY METHODS ============

  /// Get all available light themes
  static List<ThemePalette> get lightThemes => [
    materialLight,
    oceanLight,
    forestLight,
    sunsetLight,
    purpleLight,
  ];

  /// Get all available dark themes
  static List<ThemePalette> get darkThemes => [
    materialDark,
    dracula,
    nord,
    gruvboxDark,
    tokyoNight,
    monokai,
    oneDark,
    cyberpunk,
  ];

  /// Get all available themes
  static List<ThemePalette> get allThemes => [
    ...lightThemes,
    ...darkThemes,
  ];

  /// Find theme by name
  static ThemePalette? findByName(String name) {
    try {
      return allThemes.firstWhere(
        (theme) => theme.name.toLowerCase() == name.toLowerCase(),
      );
    } catch (e) {
      return null;
    }
  }

  /// Get themes by brightness
  static List<ThemePalette> getThemesByBrightness(bool isDark) {
    return allThemes.where((theme) => theme.isDark == isDark).toList();
  }
}
