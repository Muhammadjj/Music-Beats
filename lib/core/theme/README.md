# 🎨 Dynamic Theme System - Restaurant Manager

A comprehensive, modern theme system with Material Design 3 support, dynamic color schemes, and seamless integration with the Restaurant Manager application architecture.

## 📁 Architecture Structure

```
lib/core/theme/
├── 📄 export.dart                    # Main export file
├── 📄 MIGRATION.md                   # Migration guide
├── 📁 configs/
│   ├── light_theme_config.dart       # Light theme implementation
│   ├── dark_theme_config.dart        # Dark theme implementation
│   └── dynamic_theme_config.dart     # Dynamic color generation
├── 📁 constants/
│   └── theme_constants.dart          # Theme constants & defaults
├── 📁 palettes/
│   └── prebuilt_palettes.dart        # Color palette collections
├── 📁 providers/
│   └── theme_provider.dart           # Riverpod theme management
└── 📁 widgets/
    └── color_picker_dialog.dart      # Theme customization UI

lib/config/theme/
└── app_theme_config.dart              # ✅ Main app configuration
```

## 🎯 Quick Start

### 1. Configure Restaurant Manager Theme

Edit `lib/config/theme/app_theme_config.dart`:

```dart
class AppThemeConfig {
  // ============ EDSOFT IMS BRAND COLORS ============
  static const Color primaryBrand = Color(0xFF2196F3);     // EduSoft Blue
  static const Color secondaryBrand = Color(0xFF1976D2);   // Darker Blue
  static const Color accentBrand = Color(0xFF4CAF50);      // Success Green
  static const Color errorBrand = Color(0xFFE53E3E);       // Error Red
  static const Color warningBrand = Color(0xFFFF9800);     // Warning Orange

  // ============ SURFACE COLORS ============
  static const Color surfaceLight = Color(0xFFFAFAFA);     // Light background
  static const Color surfaceDark = Color(0xFF121212);      // Dark background
  static const Color cardLight = Color(0xFFFFFFFF);        // Light cards
  static const Color cardDark = Color(0xFF1E1E1E);         // Dark cards

  // ============ LAYOUT DIMENSIONS ============
  static const double radiusSmall = 8.0;    // Buttons, chips
  static const double radiusMedium = 12.0;  // Cards, containers
  static const double radiusLarge = 16.0;   // Dialogs, bottom sheets
  static const double radiusXLarge = 24.0;  // Special containers

  // ============ SPACING SYSTEM ============
  static const double spacingXSmall = 4.0;  // Minimal spacing
  static const double spacingSmall = 8.0;   // Tight spacing
  static const double spacingMedium = 16.0; // Standard spacing
  static const double spacingLarge = 24.0;  // Loose spacing
  static const double spacingXLarge = 32.0; // Extra loose spacing

  // ============ APP SHELL SPECIFIC ============
  static const double bottomNavHeight = 60.0;              // Bottom navigation height
  static const double appBarHeight = 56.0;                 // App bar height
  static const double drawerWidth = 280.0;                 // Navigation drawer width
}
```

### 2. Use in Restaurant Manager Components

```dart
class DashboardCard extends StatelessWidget {
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppThemeConfig.radiusMedium),
      ),
      child: Padding(
        padding: EdgeInsets.all(AppThemeConfig.spacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: AppThemeConfig.spacingSmall),
            child,
          ],
        ),
      ),
    );
  }
}
```

### 3. Theme-Aware App Shell Integration

```dart
// App Shell with dynamic theming
class AppShell extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Scaffold(
      backgroundColor: theme.colorScheme.background,
      body: Column(
        children: [
          // App Bar with theme colors
          Container(
            height: AppThemeConfig.appBarHeight,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha:0.2),
                ),
              ),
            ),
            child: AppBar(
              backgroundColor: Colors.transparent,
              title: Text(
                'Restaurant Manager',
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                // Theme toggle button
                IconButton(
                  onPressed: () => themeNotifier.toggleTheme(),
                  icon: Icon(
                    theme.brightness == Brightness.light
                        ? Icons.dark_mode
                        : Icons.light_mode,
                  ),
                ),
              ],
            ),
          ),
          // Content area
          Expanded(child: currentScreen),
          // Bottom navigation
          CustomBottomNavBar(),
        ],
      ),
    );
  }
}
```

## 🎨 Available Configurations

### Border Radius Values

- `radiusSmall` (8px) - Buttons, chips, input fields
- `radiusMedium` (12px) - Cards, containers
- `radiusLarge` (16px) - Dialogs, bottom sheets
- `radiusXLarge` (24px) - Special elements
- `radiusCircular` (999px) - Fully rounded elements

### Spacing Values

- `spacingTiny` (4px) - Very tight spacing
- `spacingSmall` (8px) - Tight spacing
- `spacingMedium` (16px) - Standard spacing
- `spacingLarge` (24px) - Loose spacing
- `spacingXLarge` (32px) - Very loose spacing
- `spacingXXLarge` (48px) - Extra loose spacing

### Helper Getters

```dart
// Border Radius Helpers
AppThemeConfig.borderRadiusSmall   // BorderRadius.circular(8)
AppThemeConfig.borderRadiusMedium  // BorderRadius.circular(12)
AppThemeConfig.borderRadiusLarge   // BorderRadius.circular(16)

// Padding Helpers
AppThemeConfig.paddingSmall        // EdgeInsets.all(8)
AppThemeConfig.paddingMedium       // EdgeInsets.all(16)
AppThemeConfig.paddingLarge        // EdgeInsets.all(24)

// Horizontal/Vertical Padding
AppThemeConfig.paddingHorizontalMedium  // EdgeInsets.symmetric(horizontal: 16)
AppThemeConfig.paddingVerticalMedium    // EdgeInsets.symmetric(vertical: 16)
```

### Elevation Values

- `elevationNone` (0) - No shadow
- `elevationLow` (2) - Subtle shadow
- `elevationMedium` (4) - Standard shadow
- `elevationHigh` (8) - Prominent shadow
- `elevationVeryHigh` (16) - Very prominent shadow

## 🔄 Theme Switching

### Basic Usage

```dart
// Using Consumer Widget
Consumer(
  builder: (context, ref, child) {
    final themeManager = ref.read(themeProvider.notifier);

    return IconButton(
      icon: Icon(themeManager.isDarkMode ? Icons.light_mode : Icons.dark_mode),
      onPressed: () => themeManager.toggleTheme(),
    );
  },
)
```

### Available Theme Methods

```dart
final themeManager = ref.read(themeProvider.notifier);

// Toggle between light/dark
themeManager.toggleTheme();

// Set specific theme mode
themeManager.setThemeMode(AppThemeMode.dark);
themeManager.setThemeMode(AppThemeMode.light);
themeManager.setThemeMode(AppThemeMode.system);

// Apply pre-built palette
themeManager.applyPalette('Material Light');
themeManager.applyPalette('Dracula');
themeManager.applyPalette('Nord');

// Use dynamic colors
themeManager.useDynamicColors();

// Reset to default
themeManager.resetToDefault();
```

## � Advanced Features

### Dynamic Color Schemes

The theme system supports Material Design 3 dynamic colors:

```dart
// Enable dynamic colors based on user's wallpaper (Android 12+)
final themeNotifier = ref.read(themeProvider.notifier);
await themeNotifier.enableDynamicColors();

// Or set custom seed color
await themeNotifier.setSeedColor(AppThemeConfig.primaryBrand);
```

### Custom Theme Persistence

User theme preferences are automatically saved:

```dart
class ThemeProvider extends StateNotifier<ThemeData> {
  // Automatically saves user preference
  void toggleTheme() {
    final isDark = state.brightness == Brightness.dark;
    state = isDark ? lightTheme : darkTheme;
    _saveThemePreference(!isDark);
  }

  // Load saved preference on app start
  void loadSavedTheme() async {
    final isDarkMode = await SharedPrefsService.isDarkMode();
    state = isDarkMode ? darkTheme : lightTheme;
  }
}
```

### Role-Based Theme Customization

Different roles can have theme variations:

```dart
class AdminThemeVariant {
  static ThemeData getAdminTheme(ThemeData baseTheme) {
    return baseTheme.copyWith(
      appBarTheme: baseTheme.appBarTheme.copyWith(
        backgroundColor: AppThemeConfig.primaryBrand.withValues(alpha:0.9),
      ),
      bottomNavigationBarTheme: baseTheme.bottomNavigationBarTheme.copyWith(
        selectedItemColor: AppThemeConfig.accentBrand,
      ),
    );
  }
}

// Usage in AdminAppShell
final adminTheme = AdminThemeVariant.getAdminTheme(baseTheme);
```

## 📱 Restaurant Manager Integration

### Current Implementation

The theme system is fully integrated with the Restaurant Manager architecture:

- **App Shell Integration**: Custom bottom navigation with theme-aware colors
- **Role-Based Styling**: Different visual indicators for Admin vs User roles
- **Responsive Design**: Adaptive layouts using ScreenUtil
- **Persistent Preferences**: User theme choices saved locally

### App Shell Theming

Each app shell respects the current theme:

```dart
// UserAppShell with 6 navigation items
class UserAppShell extends ConsumerStatefulWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return AppShell(
      providerKey: 'userBottomBar',
      navItems: userNavItems,
      backgroundColor: theme.colorScheme.background,
      selectedColor: theme.colorScheme.primary,
      unselectedColor: theme.colorScheme.onSurfaceVariant,
    );
  }
}

// AdminAppShell with 5 navigation items
class AdminAppShell extends ConsumerStatefulWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return AppShell(
      providerKey: 'adminBottomNavigationBar',
      navItems: adminNavItems,
      backgroundColor: theme.colorScheme.background,
      selectedColor: AppThemeConfig.accentBrand, // Admin-specific accent
      unselectedColor: theme.colorScheme.onSurfaceVariant,
    );
  }
}
```

### Screen-Specific Theming

Each feature screen follows the theme system:

- **Dashboard**: Cards with consistent styling and theme colors
- **Reports**: Data tables with theme-aware row colors
- **Tasks**: Status indicators using semantic colors
- **Profile**: Form fields with consistent styling
- **Settings**: Theme toggle and customization options

## 🎯 Best Practices for Restaurant Manager

### ✅ Recommended Patterns

```dart
// Use semantic colors for status indicators
Container(
  color: isCompleted
    ? Theme.of(context).colorScheme.primary
    : Theme.of(context).colorScheme.error,
)

// Use AppThemeConfig for consistent spacing
Padding(
  padding: EdgeInsets.all(AppThemeConfig.spacingMedium),
  child: child,
)

// Respect user's theme preference
class MyScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    // Always use theme colors instead of hardcoded values
  }
}
```

### ❌ Avoid These Patterns

```dart
// Don't hardcode colors
Container(color: Color(0xFF2196F3)); // ❌

// Don't ignore theme in custom widgets
Container(color: Colors.white); // ❌ Use theme.colorScheme.surface

// Don't use fixed spacing values
SizedBox(height: 16); // ❌ Use AppThemeConfig.spacingMedium
```

---

**Module Path**: `lib/core/theme/`  
**Last Updated**: October 2024  
**Dependencies**: Material Design 3, Riverpod, SharedPreferences  
**Related Modules**: App Shell, Navigation, Local Storage

## 🔧 Customization

### Adding New Values

To add new spacing or radius values, edit `app_theme_config.dart`:

```dart
class AppThemeConfig {
  // Add new radius value
  static const double radiusCustom = 20.0;

  // Add new spacing value
  static const double spacingCustom = 40.0;

  // Add helper getter
  static BorderRadius get borderRadiusCustom => BorderRadius.circular(radiusCustom);
}
```

### Changing Default Values

Simply update the values in `app_theme_config.dart` and they will be applied throughout the app:

```dart
// Change from 8px to 6px
static const double radiusSmall = 6.0;

// Change from 16px to 20px
static const double spacingMedium = 20.0;
```

## 🎉 Benefits

- ✅ **Consistent Design** - All elements use the same radius and spacing values
- ✅ **Easy Customization** - Change values in one place to update entire app
- ✅ **Better Maintenance** - No more hunting for hardcoded values
- ✅ **Automatic Light/Dark** - Theme switching works seamlessly
- ✅ **Type Safety** - All values are strongly typed and documented

## 📖 Migration Guide

If you have existing hardcoded values, replace them:

```dart
// OLD ❌
BorderRadius.circular(8)        → AppThemeConfig.borderRadiusSmall
BorderRadius.circular(12)       → AppThemeConfig.borderRadiusMedium
BorderRadius.circular(16)       → AppThemeConfig.borderRadiusLarge
EdgeInsets.all(8)              → AppThemeConfig.paddingSmall
EdgeInsets.all(16)             → AppThemeConfig.paddingMedium
EdgeInsets.all(24)             → AppThemeConfig.paddingLarge

// NEW ✅
AppThemeConfig.borderRadiusSmall
AppThemeConfig.borderRadiusMedium
AppThemeConfig.borderRadiusLarge
AppThemeConfig.paddingSmall
AppThemeConfig.paddingMedium
AppThemeConfig.paddingLarge
```

---

_Happy theming! 🎨 Your app now has a professional, consistent, and easily maintainable theme system._
