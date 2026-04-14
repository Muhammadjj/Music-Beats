// ignore_for_file: avoid_field_initializers_in_const_classes

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';

/// Main Music App with Bottom Navigation Bar - Uses StatefulNavigationShell
class BottomBarMusicApp extends ConsumerWidget {
  const BottomBarMusicApp({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  final List<Map<String, dynamic>> navigationItems = const [
    {
      'label': 'Home',
      'icon': LucideIcons.home,
    },
    {
      'label': 'Search',
      'icon': LucideIcons.search,
    },
    {
      'label': 'Library',
      'icon': LucideIcons.library,
    },
    {
      'label': 'Offline',
      'icon': LucideIcons.download,
    },
    {
      'label': 'Profile',
      'icon': LucideIcons.user,
    },
  ];

  void _onNavItemTapped(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        final shouldClose = await AppExitDialog.showCloseDialog(context);
        if (context.mounted && shouldClose) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navigationShell.currentIndex,
          onTap: _onNavItemTapped,
          type: BottomNavigationBarType.fixed,
          items: navigationItems
              .map(
                (item) => BottomNavigationBarItem(
                  icon: Icon(item['icon'] as IconData),
                  label: item['label'] as String,
                ),
              )
              .toList(),
        ),
        body: navigationShell,
      ),
    );
  }
}
