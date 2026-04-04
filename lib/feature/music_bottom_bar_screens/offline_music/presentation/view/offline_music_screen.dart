import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/presentation/widget/widget.dart';

class OfflineMusicScreen extends StatefulWidget {
  const OfflineMusicScreen({super.key});

  @override
  State<OfflineMusicScreen> createState() => _OfflineMusicScreenState();
}

class _OfflineMusicScreenState extends State<OfflineMusicScreen> {
  final List<Map<String, String>> _offlineSongs = [
    {
      'title': 'Die With A Smile',
      'artist': 'Lady Gaga & Bruno Mars',
      'size': '5.2 MB',
      'duration': '4:34',
    },
    {
      'title': 'A Bar Song (Tipsy)',
      'artist': 'Shaboozey',
      'size': '3.8 MB',
      'duration': '3:12',
    },
    {
      'title': 'Birds Of A Feather',
      'artist': 'Billie Eilish',
      'size': '4.1 MB',
      'duration': '3:22',
    },
    {
      'title': 'Lose Control',
      'artist': 'Teddy Swims',
      'size': '6.5 MB',
      'duration': '4:21',
    },
  ];

  double get totalSize {
    double sum = 0;
    for (final song in _offlineSongs) {
      final sizeStr = song['size'] ?? '0 MB';
      sum += double.parse(sizeStr.split(' ')[0]);
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return CustomScrollView(
      slivers: [
        //! CUSTOM APP BAR SECTION
        CustomAppBar(
          title: 'Offline',
          automaticallyImplyLeading: false,
          actions: [
            GestureDetector(
              onTap: () {},
              child: Padding(
                padding: EdgeInsets.only(right: 16.w),
                child: Icon(
                  LucideIcons.download,
                  size: 24.sp,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ],
        ),

        //! STORAGE INFO CARD SECTION
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: StorageInfoCard(
              storageSizeUsed: '${totalSize.toStringAsFixed(1)} MB',
              totalStorageCapacity: '500 MB',
              progressPercentage: totalSize / 500,
            ),
          ),
        ),

        //! SECTION HEADER FOR OFFLINE SONGS
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Text(
              'Downloaded Songs',
              style: theme.textTheme.headlineSmall,
            ),
          ),
        ),

        //! OFFLINE SONGS LIST SECTION
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: OfflineSongCard(
                title: _offlineSongs[index]['title'] ?? 'Unknown',
                artist: _offlineSongs[index]['artist'] ?? 'Unknown Artist',
                size: _offlineSongs[index]['size'] ?? '0 MB',
                onTap: () {},
              ),
            ),
            childCount: _offlineSongs.length,
          ),
        ),

        //! DOWNLOAD SECTION
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 12.h),
                Text(
                  'Manage Downloads',
                  style: theme.textTheme.headlineSmall,
                ),
                SizedBox(height: 16.h),
                ManageOptionCard(
                  icon: LucideIcons.trash2,
                  title: 'Clear All Offline',
                  subtitle: 'Remove all downloaded songs',
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      theme.colorScheme.error.withValues(alpha: 0.6),
                      theme.colorScheme.error.withValues(alpha: 0.3),
                    ],
                  ),
                  onTap: () {},
                ),
                SizedBox(height: 12.h),
                ManageOptionCard(
                  icon: LucideIcons.settings,
                  title: 'Offline Settings',
                  subtitle: 'Manage storage and quality',
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      theme.colorScheme.primary.withValues(alpha: 0.6),
                      theme.colorScheme.secondary.withValues(alpha: 0.4),
                    ],
                  ),
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),

        //! BOTTOM SPACING SECTION
        SliverToBoxAdapter(
          child: SizedBox(height: 20.h),
        ),
      ],
    );
  }
}
