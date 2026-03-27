# 🏗️ App Shell Module

A comprehensive, reusable app shell system that provides consistent navigation and layout structure across different user roles in the Restaurant Manager application.

## 🌟 Overview

The App Shell module provides a unified shell architecture that adapts to different user roles while maintaining consistency in navigation patterns, theming, and user experience. It serves as the foundation for both Admin and User interfaces.

## 📁 Module Structure

```
lib/core/app_shell/
├── 📄 app_shell.dart                    # Main AppShell widget
├── 📄 export.dart                       # Module exports
├── 📁 common/
│   └── custom_bottom_nav_bar.dart       # Bottom navigation component
├── 📁 helper/
│   └── screen_scroller.dart             # Screen scrolling utilities
├── 📁 models/
│   └── nav_item.dart                    # Navigation item model
└── 📁 providers/
    └── bottom_navigation_bar.dart       # Navigation state management
```

## 🔧 Key Components

### 1. AppShell Widget

The main shell component that wraps role-specific content:

```dart
class AppShell extends ConsumerStatefulWidget {
  final String providerKey;                    // Unique provider identifier
  final List<Map<String, dynamic>> navItems;   // Navigation items
  final List<Widget>? actions;                  // App bar actions
  final PreferredSizeWidget? appBar;           // Custom app bar
  final Widget? floatingActionButton;          // FAB
  final Color? backgroundColor;                // Background color

  const AppShell({
    super.key,
    required this.providerKey,
    required this.navItems,
    this.actions,
    this.appBar,
    this.floatingActionButton,
    this.backgroundColor,
  });
}
```

### 2. Navigation Item Model

Defines the structure for navigation items:

```dart
class NavItem {
  final String label;          // Display name
  final IconData icon;         // Icon
  final Widget screen;         // Target screen
  final bool isActive;         // Current selection state
  final Color? activeColor;    // Active state color
  final Color? inactiveColor;  // Inactive state color

  const NavItem({
    required this.label,
    required this.icon,
    required this.screen,
    this.isActive = false,
    this.activeColor,
    this.inactiveColor,
  });
}
```

### 3. Bottom Navigation Provider

Manages navigation state with Riverpod:

```dart
class BottomNavigationNotifier extends StateNotifier<BottomNavigationState> {
  void updateSelectedIndex(int index) {
    state = state.copyWith(selectedIndex: index);
  }

  void setNavItems(List<NavItem> items) {
    state = state.copyWith(navItems: items);
  }

  Widget getCurrentScreen() {
    if (state.selectedIndex < state.navItems.length) {
      return state.navItems[state.selectedIndex].screen;
    }
    return Container(); // Fallback
  }
}
```

## 🚀 Usage Examples

### Basic Implementation

```dart
class UserAppShell extends ConsumerStatefulWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Map<String, dynamic>> userNavItems = [
      {
        'label': 'Tasks',
        'icon': AppIcons.tasks,
        'screen': TasksScreen(),
      },
      {
        'label': 'Reports',
        'icon': AppIcons.reports,
        'screen': ReportsScreen(),
      },
      {
        'label': 'Dashboard',
        'icon': AppIcons.dashboard,
        'screen': UserDashboard(),
      },
      {
        'label': 'Notes',
        'icon': AppIcons.notes,
        'screen': NotesScreen(),
      },
      {
        'label': 'Profile',
        'icon': AppIcons.profile,
        'screen': ProfileScreen(),
      },
      {
        'label': 'Settings',
        'icon': AppIcons.settings,
        'screen': AppSettingsScreen(),
      },
    ];

    return AppShell(
      providerKey: 'userBottomBar',
      navItems: userNavItems,
      actions: [
        IconButton(
          onPressed: () => _handleNotifications(),
          icon: Icon(Icons.notifications),
        ),
      ],
    );
  }
}
```

### Admin Implementation

```dart
class AdminAppShell extends ConsumerStatefulWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Map<String, dynamic>> adminNavItems = [
      {
        'label': 'Analytics',
        'icon': AppIcons.analytics,
        'screen': AnalyticsScreen(),
      },
      {
        'label': 'Assignments',
        'icon': AppIcons.assignment,
        'screen': AssignmentsScreen(),
      },
      {
        'label': 'Dashboard',
        'icon': AppIcons.dashboard,
        'screen': AdminDashboard(),
      },
      {
        'label': 'Announcements',
        'icon': AppIcons.notifications,
        'screen': AnnouncementsScreen(),
      },
      {
        'label': 'Notifications',
        'icon': AppIcons.notifications,
        'screen': NotificationsScreen(),
      },
    ];

    return AppShell(
      providerKey: 'adminBottomNavigationBar',
      navItems: adminNavItems,
      backgroundColor: Theme.of(context).colorScheme.surface,
      actions: [
        PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(
              child: Text('Admin Settings'),
              onTap: () => _openAdminSettings(),
            ),
            PopupMenuItem(
              child: Text('System Status'),
              onTap: () => _checkSystemStatus(),
            ),
          ],
        ),
      ],
    );
  }
}
```

## 🎨 Theme Integration

The App Shell fully integrates with the Restaurant Manager theme system:

### Theme-Aware Styling

```dart
class AppShell extends ConsumerStatefulWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final themeNotifier = ref.read(themeProvider.notifier);

    return Scaffold(
      backgroundColor: backgroundColor ?? theme.colorScheme.background,
      appBar: appBar ?? CustomAppBar(
        title: 'Restaurant Manager',
        backgroundColor: theme.colorScheme.surface,
        foregroundColor: theme.colorScheme.onSurface,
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
          ...?actions,
        ],
      ),
      body: _buildBody(),
      bottomNavigationBar: CustomBottomNavBar(
        navItems: navItems,
        providerKey: providerKey,
        selectedColor: theme.colorScheme.primary,
        unselectedColor: theme.colorScheme.onSurfaceVariant,
        backgroundColor: theme.colorScheme.surface,
      ),
      floatingActionButton: floatingActionButton,
    );
  }
}
```

### Responsive Design

```dart
class AppShell extends ConsumerStatefulWidget {
  Widget _buildBody() {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Responsive design based on screen size
        if (constraints.maxWidth > 768) {
          // Tablet/Desktop layout
          return Row(
            children: [
              NavigationRail(
                destinations: _buildRailDestinations(),
                selectedIndex: selectedIndex,
                onDestinationSelected: _onDestinationSelected,
              ),
              Expanded(child: _getCurrentScreen()),
            ],
          );
        } else {
          // Mobile layout
          return Column(
            children: [
              Expanded(child: _getCurrentScreen()),
              CustomBottomNavBar(/* ... */),
            ],
          );
        }
      },
    );
  }
}
```

## 🔄 State Management

### Navigation State

```dart
class BottomNavigationState {
  final int selectedIndex;
  final List<NavItem> navItems;
  final bool isLoading;

  const BottomNavigationState({
    this.selectedIndex = 2, // Default to middle item (Dashboard)
    this.navItems = const [],
    this.isLoading = false,
  });

  BottomNavigationState copyWith({
    int? selectedIndex,
    List<NavItem>? navItems,
    bool? isLoading,
  }) {
    return BottomNavigationState(
      selectedIndex: selectedIndex ?? this.selectedIndex,
      navItems: navItems ?? this.navItems,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
```

### Provider Setup

```dart
// Multiple providers for different roles
final userBottomNavigationProvider =
    StateNotifierProvider<BottomNavigationNotifier, BottomNavigationState>(
  (ref) => BottomNavigationNotifier(),
);

final adminBottomNavigationProvider =
    StateNotifierProvider<BottomNavigationNotifier, BottomNavigationState>(
  (ref) => BottomNavigationNotifier(),
);

// Dynamic provider lookup
StateNotifierProvider<BottomNavigationNotifier, BottomNavigationState>
getNavigationProvider(String providerKey) {
  switch (providerKey) {
    case 'userBottomBar':
      return userBottomNavigationProvider;
    case 'adminBottomNavigationBar':
      return adminBottomNavigationProvider;
    default:
      throw Exception('Unknown provider key: $providerKey');
  }
}
```

## 🔧 Customization Options

### Navigation Items Configuration

```dart
// Enhanced navigation item with additional properties
Map<String, dynamic> createNavItem({
  required String label,
  required IconData icon,
  required Widget screen,
  bool showBadge = false,
  int badgeCount = 0,
  Color? badgeColor,
  VoidCallback? onTap,
  VoidCallback? onLongPress,
}) {
  return {
    'label': label,
    'icon': icon,
    'screen': screen,
    'showBadge': showBadge,
    'badgeCount': badgeCount,
    'badgeColor': badgeColor,
    'onTap': onTap,
    'onLongPress': onLongPress,
  };
}
```

### Custom App Bar

```dart
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool showBackButton;

  const CustomAppBar({
    super.key,
    required this.title,
    this.actions,
    this.backgroundColor,
    this.foregroundColor,
    this.showBackButton = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AppBar(
      title: Text(
        title,
        style: theme.textTheme.titleLarge?.copyWith(
          color: foregroundColor ?? theme.colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      backgroundColor: backgroundColor ?? theme.colorScheme.surface,
      foregroundColor: foregroundColor ?? theme.colorScheme.onSurface,
      elevation: 0,
      automaticallyImplyLeading: showBackButton,
      actions: actions,
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Container(
          height: 1,
          color: theme.colorScheme.outline.withOpacity(0.2),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(AppThemeConfig.appBarHeight);
}
```

## 🐛 Troubleshooting

### Common Issues

1. **Navigation not working**:

   - Verify `providerKey` is unique for each app shell
   - Check that provider is properly registered
   - Ensure navigation items are correctly formatted

2. **Theme not applying**:

   - Verify theme provider is available in widget tree
   - Check AppThemeConfig values
   - Ensure proper context usage

3. **State not persisting**:
   - Check provider lifecycle
   - Verify state management implementation
   - Ensure proper navigation item updates

### Debug Navigation State

```dart
// Add logging to track navigation state
class BottomNavigationNotifier extends StateNotifier<BottomNavigationState> {
  void updateSelectedIndex(int index) {
    debugPrint('🧭 Navigation: Switching to index $index');
    debugPrint('🧭 Current items: ${state.navItems.length}');

    state = state.copyWith(selectedIndex: index);

    debugPrint('🧭 New state: ${state.selectedIndex}');
  }
}
```

## 🎯 Best Practices

1. **Use Unique Provider Keys**: Ensure each app shell has a unique `providerKey`
2. **Consistent Navigation Items**: Follow the same structure for all navigation items
3. **Theme Integration**: Always use theme colors instead of hardcoded values
4. **Responsive Design**: Consider different screen sizes in your implementation
5. **State Management**: Use proper state management for navigation state
6. **Accessibility**: Ensure navigation items are properly labeled for accessibility

---

**Module Path**: `lib/core/app_shell/`  
**Last Updated**: October 2024  
**Dependencies**: Riverpod, Theme Module, Navigation Module  
**Related Modules**: Roles, Navigation, Theme
