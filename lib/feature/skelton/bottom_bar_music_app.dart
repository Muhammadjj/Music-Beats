import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/presentation/view/music_home_screen.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/presentation/view/library_music_screen.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/presentation/view/offline_music_screen.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/profile_music/presentation/view/profile_music_screen.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/search_music/presentation/view/search_music_screen.dart';

/// Main Music App with Bottom Navigation Bar
class BottomBarMusicApp extends StatefulWidget {
  const BottomBarMusicApp({super.key});

  @override
  State<BottomBarMusicApp> createState() => _BottomBarMusicAppState();
}

class _BottomBarMusicAppState extends State<BottomBarMusicApp> {
  late int _selectedIndex;
  // late PageController _pageController;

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
      'screen': const LibraryMusicBeatsScreen(),
    },
    {
      'label': 'Offline',
      'icon': LucideIcons.download,
      'screen': const OfflineMusicScreen(),
    },
    {
      'label': 'Profile',
      'icon': LucideIcons.user,
      'screen': const ProfileMusicScreen(),
    },
  ];

  @override
  void initState() {
    super.initState();
    _selectedIndex = 0;
    // _pageController = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    // _pageController.dispose();
    super.dispose();
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // _pageController.animateToPage(
    //   index,
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeInOutCubic,
    // );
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
