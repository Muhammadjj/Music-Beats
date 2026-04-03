import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/presentation/widget/widget.dart';

class HomeScreenMusicBeats extends StatefulWidget {
  const HomeScreenMusicBeats({super.key});

  @override
  State<HomeScreenMusicBeats> createState() => _HomeScreenMusicBeatsState();
}

class _HomeScreenMusicBeatsState extends State<HomeScreenMusicBeats> {
  late final List<HomeMusicItemModel> items;
  final CarouselController _carouselController = CarouselController();

  @override
  void initState() {
    super.initState();
    items = MusicDataProvider.getRecentItems();
  }

  void _onCarouselTap(int index) {
    CustomSnackbarWidget.showSuccessSnackbar(
      context: context,
      message: 'Playing: ${items[index].title}',
    );
  }

  void _onPlayTap(int index) {
    CustomSnackbarWidget.showInfoSnackbar(
      context: context,
      message: 'Playing: ${items[index].title}',
    );
  }

  Future<void> _navigateToSettings() async {
    await context.push('/settings');
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        CustomAppBar(
          title: 'Discovery',
          automaticallyImplyLeading: false,
          actions: [
            GestureDetector(
              onTap: () {},
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Icon(LucideIcons.search),
              ),
            ),
            GestureDetector(
              onTap: _navigateToSettings,
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Icon(LucideIcons.settings),
              ),
            ),
          ],
        ),
        SliverList(
          delegate: SliverChildListDelegate([
            //! Trending Section
            Padding(
              padding: EdgeInsets.only(left: 20.w, top: 16.h, bottom: 16.h),
              child: const Text(
                'Trending Now',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 250.h,
              child: CarouselView.weighted(
                controller: _carouselController,
                itemSnapping: true,
                shrinkExtent: 200.h,
                flexWeights: const [1, 5, 1],
                itemClipBehavior: Clip.none,
                onTap: _onCarouselTap,
                children: [
                  for (final item in items)
                    CarouselCard(
                      item: item,
                      onTap: () => _onCarouselTap(items.indexOf(item)),
                    ),
                ],
              ),
            ),

            //! All Tracks Section
            Padding(
              padding: EdgeInsets.only(left: 20.w, top: 24.h, bottom: 12.h),
              child: const Text(
                'All Tracks',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            ...items.map(
              (item) => HomeTrackListItemWidget(
                item: item,
                onPlay: () => _onPlayTap(items.indexOf(item)),
              ),
            ),
          ]),
        ),
      ],
    );
  }
}

//! Data Model
class HomeMusicItemModel {
  HomeMusicItemModel({
    required this.title,
    required this.subtitle,
    required this.image,
  });
  final String title;
  final String subtitle;
  final String image;
}

// Data Provider/Service
class MusicDataProvider {
  static List<HomeMusicItemModel> getRecentItems() {
    return [
      HomeMusicItemModel(
        title: 'Die With A Smile',
        subtitle: 'Lady Gaga & Bruno Mars',
        image:
            'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'A Bar Song (Tipsy)',
        subtitle: 'Shaboozey',
        image:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Birds Of A Feather',
        subtitle: 'Billie Eilish',
        image:
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Lose Control',
        subtitle: 'Teddy Swims',
        image:
            'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Midnight Dreams',
        subtitle: 'Luna Echo',
        image:
            'https://images.unsplash.com/photo-1487180144351-b8472da7d491?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Ocean Breeze',
        subtitle: 'Aqua Vibes',
        image:
            'https://images.unsplash.com/photo-1499454163b27b112eb83becc5e26900c6ceceefb?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Forest Walk',
        subtitle: 'Green Soul',
        image:
            'https://images.unsplash.com/photo-1511379938547-c1f69b13d835?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'The Art Of Loving',
        subtitle: 'Olivia Dean',
        image:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Mayhem',
        subtitle: 'Lady Gaga',
        image:
            'https://images.unsplash.com/photo-1514525253161-7a46d19cd819?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Debí Tirar Más Fotos',
        subtitle: 'Bad Bunny',
        image:
            'https://images.unsplash.com/photo-1459749411175-04bf5292ceea?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Luther',
        subtitle: 'Kendrick Lamar & SZA',
        image:
            'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Midnight Drive',
        subtitle: 'Neon Nights',
        image:
            'https://images.unsplash.com/photo-1487180144351-b8472da7d491?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Summer Rain',
        subtitle: 'Echo Collective',
        image:
            'https://images.unsplash.com/photo-1499454163b27b112eb83becc5e26900c6ceceefb?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Heartbreak Hotel',
        subtitle: 'Vintage Vibes',
        image:
            'https://images.unsplash.com/photo-1511379938547-c1f69b13d835?w=600&h=800&fit=crop',
      ),
      HomeMusicItemModel(
        title: 'Electric Soul',
        subtitle: 'Cyber Pulse',
        image:
            'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=600&h=800&fit=crop',
      ),
    ];
  }
}
