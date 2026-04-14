# 🔄 Theme System Migration Guide

This guide helps you migrate from the old theme system to the new advanced theme system.

## 📊 Before vs After

### ❌ Old Way (Don't use anymore)
```dart
// Old static colors
Container(
  color: AppColors.primary,  // Static, no theme support
  child: Text(
    'Hello',
    style: TextStyle(color: AppColors.textLight),  // No dark mode
  ),
)

// Old theme switching
if (isDark) {
  return AppColors.backgroundDark;
} else {
  return AppColors.backgroundLight;
}
```

### ✅ New Way (Use this)
```dart
// New theme-aware colors
Container(
  color: Theme.of(context).primaryColor,  // Automatic theme support
  child: Text(
    'Hello',
    style: Theme.of(context).textTheme.bodyLarge,  // Auto light/dark
  ),
)

// New theme switching
final themeManager = ref.read(themeProvider.notifier);
themeManager.toggleTheme();  // Automatic light/dark switch
```

## 🚀 Step-by-Step Migration

### Step 1: Update Color References

Replace all static color references:

```dart
// OLD ❌
AppColors.primary          → Theme.of(context).primaryColor
AppColors.secondary        → Theme.of(context).colorScheme.secondary  
AppColors.accent          → Theme.of(context).colorScheme.tertiary
AppColors.backgroundLight → Theme.of(context).scaffoldBackgroundColor
AppColors.backgroundDark  → Theme.of(context).scaffoldBackgroundColor
AppColors.textLight       → Theme.of(context).colorScheme.onBackground
AppColors.textDark        → Theme.of(context).colorScheme.onBackground

// NEW ✅
// All colors automatically adapt to light/dark theme!
```

### Step 2: Update Text Styles

```dart
// OLD ❌
Text(
  'Hello',
  style: TextStyle(
    color: AppColors.textLight,
    fontSize: 16,
    fontWeight: FontWeight.bold,
  ),
)

// NEW ✅
Text(
  'Hello',
  style: Theme.of(context).textTheme.headlineSmall,  // Pre-styled & theme-aware
)

// Or custom with theme colors
Text(
  'Hello',
  style: TextStyle(
    color: Theme.of(context).colorScheme.onBackground,  // Auto light/dark
    fontSize: 16,
    fontWeight: FontWeight.bold,
  ),
)
```

### Step 3: Update Theme Management

```dart
// OLD ❌ (Remove this)
class OldThemeNotifier extends StateNotifier<ThemeState> {
  // Complex manual theme management
}

// NEW ✅ (Use this)
class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeManager = ref.read(themeProvider.notifier);
    
    // Simple theme operations
    return IconButton(
      icon: Icon(themeManager.isDarkMode ? Icons.light_mode : Icons.dark_mode),
      onPressed: () => themeManager.toggleTheme(),
    );
  }
}
```

### Step 4: Update App Setup

```dart
// In your main.dart

// OLD ❌
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(primarySwatch: Colors.blue),  // Static theme
      home: HomePage(),
    );
  }
}

// NEW ✅
class MyApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeDataProvider);  // Dynamic theme
    
    return MaterialApp(
      theme: theme,  // Automatically updates with user preferences
      home: HomePage(),
    );
  }
}
```

## 🎨 Color Migration Table

| Old Static Color | New Theme-Aware Color | Usage |
|------------------|------------------------|-------|
| `AppColors.primary` | `Theme.of(context).primaryColor` | Primary brand color |
| `AppColors.secondary` | `Theme.of(context).colorScheme.secondary` | Secondary color |
| `AppColors.accent` | `Theme.of(context).colorScheme.tertiary` | Accent/highlight color |
| `AppColors.backgroundLight` | `Theme.of(context).scaffoldBackgroundColor` | Background color |
| `AppColors.backgroundDark` | `Theme.of(context).scaffoldBackgroundColor` | Background color |
| `AppColors.textLight` | `Theme.of(context).colorScheme.onBackground` | Text color |
| `AppColors.textDark` | `Theme.of(context).colorScheme.onBackground` | Text color |

## 🔧 Common Migration Patterns

### Pattern 1: Container with Background
```dart
// OLD ❌
Container(
  color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
  child: child,
)

// NEW ✅
Container(
  color: Theme.of(context).scaffoldBackgroundColor,
  child: child,
)
```

### Pattern 2: Conditional Text Color
```dart
// OLD ❌
Text(
  'Hello',
  style: TextStyle(
    color: isDark ? AppColors.textDark : AppColors.textLight,
  ),
)

// NEW ✅
Text(
  'Hello',
  style: TextStyle(
    color: Theme.of(context).colorScheme.onBackground,
  ),
)
```

### Pattern 3: Custom Widgets
```dart
// OLD ❌
class CustomButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,  // Static
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        'Button',
        style: TextStyle(color: Colors.white),  // Static
      ),
    );
  }
}

// NEW ✅
class CustomButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,  // Theme-aware
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        'Button',
        style: TextStyle(
          color: Theme.of(context).colorScheme.onPrimary,  // Auto contrast
        ),
      ),
    );
  }
}
```

## 🎯 Quick Configuration

### 1. Set Your Brand Colors
Open `lib/app/theme/app_theme_config.dart`:
```dart
static const Color primaryBrand = Color(0xFF007ACC);    // Your primary
static const Color secondaryBrand = Color(0xFF42A5F5);  // Your secondary  
static const Color accentBrand = Color(0xFF2196F3);     // Your accent
```

### 2. Setup Theme Provider
In your main.dart:
```dart
void main() {
  runApp(
    ProviderScope(  // Add this
      child: MyApp(),
    ),
  );
}
```

### 3. Use New Theme
```dart
class MyApp extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeDataProvider);
    
    return MaterialApp(
      theme: theme,
      home: HomePage(),
    );
  }
}
```

## ✅ Migration Checklist

- [ ] Replace all `AppColors.*` references with `Theme.of(context).*`
- [ ] Update text styles to use theme text styles
- [ ] Remove manual dark/light theme switching logic
- [ ] Setup new theme provider in main.dart
- [ ] Configure brand colors in `app_theme_config.dart`
- [ ] Test theme switching functionality
- [ ] Add theme toggle button to UI
- [ ] Test all pre-built themes
- [ ] Verify colors in both light and dark modes
- [ ] Update any custom widgets to use theme colors

## 🆘 Common Issues & Solutions

### Issue: Colors not updating when theme changes
**Solution:** Make sure you're using `Theme.of(context)` instead of static colors.

### Issue: Text not readable in dark mode
**Solution:** Use `Theme.of(context).colorScheme.onBackground` instead of static text colors.

### Issue: Import errors
**Solution:** Update import paths and ensure all theme files are in the correct location.

### Issue: Theme not persisting
**Solution:** The new theme system automatically saves preferences. Make sure you're using the theme providers.

## 🎉 Benefits After Migration

- ✅ **Automatic light/dark support** - No more manual theme switching
- ✅ **Consistent colors** - All colors follow theme automatically  
- ✅ **Better user experience** - System theme following
- ✅ **Easy customization** - Change colors in one place
- ✅ **Pre-built themes** - 13+ professional themes ready to use
- ✅ **Type safety** - No more color typos or mistakes
- ✅ **Future proof** - Easy to extend and maintain
- ✅ **Material 3 support** - Latest design system features

Happy migrating! 🎨✨
