import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/presentation/view/music_home_screen.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/search_music/presentation/view/search_music_screen.dart';

/// Main Music App with Bottom Navigation Bar
class BottomBarMusicApp extends StatefulWidget {
  const BottomBarMusicApp({super.key});

  @override
  State<BottomBarMusicApp> createState() => _BottomBarMusicAppState();
}

class _BottomBarMusicAppState extends State<BottomBarMusicApp> {
  late int _selectedIndex;
  late PageController _pageController;

  final List<Map<String, dynamic>> navigationItems = [
    {
      'label': 'Home',
      'icon': LucideIcons.home,
      'screen': const HomeScreenMusicBeats(),
    },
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

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
    _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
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
      body: navigationItems[_selectedIndex]['screen'] as Widget,
    );
  }
}

/// Library Screen
class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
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
            const SizedBox(height: 32),
            // Add some placeholder items
            SizedBox(
              height: 250,
              child: ListView.builder(
                itemCount: 5,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(LucideIcons.music),
                    title: Text('Playlist ${index + 1}'),
                    subtitle: Text('${5 - index} songs'),
                  );
                },
              ),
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
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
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
            const SizedBox(height: 32),
            // Add some placeholder favorite items
            SizedBox(
              height: 300,
              child: ListView.builder(
                itemCount: 8,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: const Icon(LucideIcons.heart),
                    title: Text('Favorite Song ${index + 1}'),
                    subtitle: const Text('Artist Name'),
                    trailing: const Icon(Icons.play_circle_fill),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
