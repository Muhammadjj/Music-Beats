import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';

/// ====================== SEARCH SCREEN ======================
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<String> _searchResults = [];
  bool _hasSearched = false;

  final List<Map<String, String>> _allSongs = [
    {'title': 'Die With A Smile', 'artist': 'Lady Gaga & Bruno Mars'},
    {'title': 'A Bar Song (Tipsy)', 'artist': 'Shaboozey'},
    {'title': 'Birds Of A Feather', 'artist': 'Billie Eilish'},
    {'title': 'Lose Control', 'artist': 'Teddy Swims'},
    {'title': 'Midnight Dreams', 'artist': 'Luna Echo'},
    {'title': 'Ocean Breeze', 'artist': 'Aqua Vibes'},
    {'title': 'Forest Walk', 'artist': 'Green Soul'},
    {'title': 'The Art Of Loving', 'artist': 'Olivia Dean'},
    {'title': 'Mayhem', 'artist': 'Lady Gaga'},
    {'title': 'Luther', 'artist': 'Kendrick Lamar & SZA'},
    {'title': 'Midnight Drive', 'artist': 'Neon Nights'},
    {'title': 'Summer Rain', 'artist': 'Echo Collective'},
    {'title': 'Heartbreak Hotel', 'artist': 'Vintage Vibes'},
    {'title': 'Electric Soul', 'artist': 'Cyber Pulse'},
  ];

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _hasSearched = false;
        _searchResults = [];
      });
      return;
    }

    final results = _allSongs
        .where(
          (song) =>
              song['title']!.toLowerCase().contains(query.toLowerCase()) ||
              song['artist']!.toLowerCase().contains(query.toLowerCase()),
        )
        .map((song) => '${song['title']} • ${song['artist']}')
        .toList();

    setState(() {
      _hasSearched = true;
      _searchResults = results;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScrollView(
      slivers: [
        // Collapsing Title Header
        SliverAppBar(
          expandedHeight: 140.h,
          floating: false,
          pinned: true,
          snap: false,
          automaticallyImplyLeading: false,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: theme.scaffoldBackgroundColor,
          flexibleSpace: FlexibleSpaceBar(
            centerTitle: false,
            titlePadding: EdgeInsets.only(
              left: 16.w,
              right: 16.w,
              bottom: 16.h,
            ),
            title: Text(
              'Search',
              style: TextStyle(
                fontSize: 28.sp,
                fontWeight: FontWeight.bold,
                fontFamily: 'Gilroy',
                letterSpacing: 0.5,
                color: theme.textTheme.headlineSmall?.color,
              ),
            ),
            background: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    theme.scaffoldBackgroundColor,
                    theme.scaffoldBackgroundColor.withOpacity(0.9),
                  ],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: -40,
                    right: -40,
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.primary.withOpacity(0.07),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -20,
                    left: -50,
                    child: Container(
                      width: 140,
                      height: 140,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: theme.colorScheme.secondary.withOpacity(0.05),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Pinned Search Field Header (Fixed Overflow)
        SliverPersistentHeader(
          pinned: true,
          delegate: _SearchFieldDelegate(
            searchController: _searchController,
            onSearchChanged: _performSearch,
            theme: theme,
          ),
        ),

        // Content Area (Empty State, No Result, or List)
        if (!_hasSearched)
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 100.h),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      LucideIcons.search,
                      size: 72.sp,
                      color: theme.textTheme.bodyMedium?.color?.withOpacity(
                        0.25,
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Text(
                      'Search songs, artists, or playlists',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: theme.textTheme.bodyMedium?.color?.withOpacity(
                          0.55,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else if (_searchResults.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 100.h),
              child: Center(
                child: Column(
                  children: [
                    Icon(
                      LucideIcons.music,
                      size: 72.sp,
                      color: theme.colorScheme.error.withOpacity(0.3),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'No results found',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: theme.textTheme.bodyMedium?.color?.withOpacity(
                          0.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) => SearchResultCard(
                title: _searchResults[index].split(' • ')[0],
                artist: _searchResults[index].split(' • ')[1],
                onTap: () {
                  CustomSnackbarWidget.showSuccessSnackbar(
                    context: context,
                    message:
                        'Now Playing: ${_searchResults[index].split(' • ')[0]}',
                  );
                },
              ),
              childCount: _searchResults.length,
            ),
          ),
      ],
    );
  }
}

// ====================== SEARCH RESULT CARD (Same as before) ======================
class SearchResultCard extends StatelessWidget {
  final String title;
  final String artist;
  final VoidCallback onTap;

  const SearchResultCard({
    required this.title,
    required this.artist,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            color: theme.cardColor.withOpacity(0.6),
            border: Border.all(
              color: theme.colorScheme.outline.withOpacity(0.08),
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(14.w),
            child: Row(
              children: [
                Container(
                  width: 56.w,
                  height: 56.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: theme.colorScheme.primary.withOpacity(0.15),
                  ),
                  child: const Center(child: Icon(LucideIcons.music, size: 28)),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        artist,
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: theme.textTheme.bodyMedium?.color?.withOpacity(
                            0.65,
                          ),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                Icon(
                  LucideIcons.playCircle,
                  color: theme.colorScheme.primary,
                  size: 28.sp,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ====================== FIXED SEARCH FIELD DELEGATE ======================
class _SearchFieldDelegate extends SliverPersistentHeaderDelegate {
  final TextEditingController searchController;
  final void Function(String) onSearchChanged;
  final ThemeData theme;

  _SearchFieldDelegate({
    required this.searchController,
    required this.onSearchChanged,
    required this.theme,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(
      color: theme.scaffoldBackgroundColor,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 8.h,
      ), // Reduced vertical padding
      child: SizedBox(
        height: 56.h, // Fixed safe height for TextField
        child: CustomTextField(
          label: '',
          controller: searchController,
          onChanged: onSearchChanged,
          hint: 'Search songs, artists...',
          icon: LucideIcons.search,
        ),
      ),
    );
  }

  @override
  double get maxExtent => 72.h; // Slightly increased

  @override
  double get minExtent => 72.h;

  @override
  bool shouldRebuild(covariant _SearchFieldDelegate oldDelegate) => false;
}
