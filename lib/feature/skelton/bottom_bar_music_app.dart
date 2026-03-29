import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/core/app_shell/export.dart';
import 'package:music_beats/export/export.dart';

/// Main Music App with Bottom Navigation Bar
class BottomBarMusicApp extends StatelessWidget {
  const BottomBarMusicApp({super.key});

  // Define navigation items for the bottom bar
  static const String shellKey = 'music_app_shell';

  @override
  Widget build(BuildContext context) {
    // Navigation items with screens and labels
    final navigationItems = <Map<String, dynamic>>[
      {'label': 'Home', 'icon': LucideIcons.home, 'screen': const HomeScreen()},
      {
        'label': 'Search',
        'icon': LucideIcons.search,
        'screen': const SearchScreen(),
      },
      {
        'label': 'Library',
        'icon': LucideIcons.library,
        'screen': const LibraryScreen(),
      },
      {
        'label': 'Favorites',
        'icon': LucideIcons.heart,
        'screen': const FavoritesScreen(),
      },
    ];

    return AppShell(
      providerKey: shellKey,
      navItems: navigationItems,
      actions: [
        GestureDetector(
          onTap: () async {
            // Navigate to settings screen
            await context.push('/settings');
          },
          child: const Icon(
            Icons.settings,
            color: Colors.black,
          ),
        ),
      ],
      userRole: 'user',
    );
  }
}

/// Home Screen
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.music,
              size: 80,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 16),
            Text(
              'Welcome to Music Beats',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Discover and play your favorite songs',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            GestureDetector(
              onTap: () async {
                // Navigate to settings screen
                await context.push('/settings');
              },
              child: const Icon(
                Icons.settings,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Search Screen
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search songs, artists, playlists...',
                prefixIcon: const Icon(LucideIcons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Center(
                child: Text(
                  'Start typing to search',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Library Screen
class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.library,
              size: 80,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 16),
            Text(
              'Your Library',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Your saved playlists and songs will appear here',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

/// Favorites Screen
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              LucideIcons.heart,
              size: 80,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 16),
            Text(
              'Your Favorites',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Your favorite songs will appear here',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
