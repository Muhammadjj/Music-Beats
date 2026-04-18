import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';

class LibraryMusicBeatsScreen extends StatefulWidget {
  const LibraryMusicBeatsScreen({super.key});

  @override
  State<LibraryMusicBeatsScreen> createState() =>
      _LibraryMusicBeatsScreenState();
}

class _LibraryMusicBeatsScreenState extends State<LibraryMusicBeatsScreen> {
  final List<Map<String, dynamic>> _playlists = [
    {
      'name': 'My Favorites',
      'songs': 42,
      'color': const Color(0xFF6366F1),
      'icon': LucideIcons.heart,
    },
    {
      'name': 'Chill Vibes',
      'songs': 28,
      'color': const Color(0xFF8B5CF6),
      'icon': LucideIcons.music,
    },
    {
      'name': 'Workout Mix',
      'songs': 35,
      'color': const Color(0xFFEC4899),
      'icon': LucideIcons.zap,
    },
    {
      'name': 'Study Session',
      'songs': 19,
      'color': const Color(0xFF14B8A6),
      'icon': LucideIcons.headphones,
    },
    {
      'name': 'Road Trip',
      'songs': 56,
      'color': const Color(0xFFF59E0B),
      'icon': LucideIcons.radio,
    },
    {
      'name': 'Sleep Sounds',
      'songs': 24,
      'color': const Color(0xFF3B82F6),
      'icon': LucideIcons.moon,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScrollView(
      slivers: [
        CustomAppBar(
          title: 'Library',
          automaticallyImplyLeading: false,

          actions: [
            Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: GestureDetector(
                onTap: () {},
                child: Icon(
                  LucideIcons.search,
                  size: 24.sp,
                  color: theme.iconTheme.color,
                ),
              ),
            ),
          ],
        ),

        // ====================== TABS SECTION ======================
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              children: [
                Expanded(
                  child: _buildTabButton(
                    context: context,
                    label: 'Playlists',
                    isActive: true,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildTabButton(
                    context: context,
                    label: 'Downloaded',
                    isActive: false,
                  ),
                ),
              ],
            ),
          ),
        ),

        // ====================== PLAYLISTS GRID ======================
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              mainAxisSpacing: 16.h,
              crossAxisSpacing: 12.w,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildPlaylistCard(
                context,
                _playlists[index],
              ),
              childCount: _playlists.length,
            ),
          ),
        ),

        // ====================== BOTTOM SPACING ======================
        SliverToBoxAdapter(
          child: SizedBox(height: 20.h),
        ),
      ],
    );
  }

  Widget _buildTabButton({
    required BuildContext context,
    required String label,
    required bool isActive,
  }) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isActive ? theme.colorScheme.primary : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Center(
        child: Text(
          label,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
            color: isActive
                ? theme.colorScheme.primary
                : theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.6),
          ),
        ),
      ),
    );
  }

  Widget _buildPlaylistCard(
    BuildContext context,
    Map<String, dynamic> playlist,
  ) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              (playlist['color'] as Color).withValues(alpha: 0.9),
              (playlist['color'] as Color).withValues(alpha: 0.5),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: (playlist['color'] as Color).withValues(alpha: 0.2),
              blurRadius: 12.r,
              offset: Offset(0, 4.h),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background decorative circle
            Positioned(
              top: -20.h,
              right: -20.w,
              child: Container(
                width: 120.w,
                height: 120.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.1),
                ),
              ),
            ),

            // Content
            Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon and name
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withValues(alpha: 0.25),
                        ),
                        child: Center(
                          child: Icon(
                            playlist['icon'] as IconData,
                            size: 24.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        playlist['name'] as String,
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),

                  // Song count
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${playlist['songs']} songs',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                      Icon(
                        LucideIcons.chevronRight,
                        size: 18.sp,
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
