import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final CarouselController _carouselController = CarouselController();

  List<Map<String, String>> _getRecentItems() {
    return [
      {
        'title': 'Business Update',
        'subtitle': 'Meta AI',
        'image': 'https://picsum.photos/id/1015/600/800',
      },
      {
        'title': 'Video Clip',
        'subtitle': 'Instagram Reel',
        'image': 'https://picsum.photos/id/201/600/800',
      },
      {
        'title': 'Code Snippet',
        'subtitle': 'Matrix Example',
        'image': 'https://picsum.photos/id/237/600/800',
      },
      {
        'title': 'Midnight Dreams',
        'subtitle': 'Luna Echo',
        'image': 'https://picsum.photos/id/870/600/800',
      },
      {
        'title': 'Ocean Breeze',
        'subtitle': 'Aqua Vibes',
        'image': 'https://picsum.photos/id/133/600/800',
      },
      {
        'title': 'Forest Walk',
        'subtitle': 'Green Soul',
        'image': 'https://picsum.photos/id/201/600/800',
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final items = _getRecentItems();

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 20.w, top: 30.h, bottom: 16.h),
              child: const Text(
                'Recent',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 400.h,
              child: CarouselView.weighted(
                controller: _carouselController,
                itemSnapping: true,
                scrollDirection: Axis.vertical,
                flexWeights: const [
                  1,
                  5,
                  1,
                ],
                // elevation: 4,
                children: items.map(_buildM3Card).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildM3Card(Map<String, String> item) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w), // Spacing between cards
      child: GestureDetector(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Opened: ${item['title']}')),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28.r),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background Image
                Image.network(
                  item['image']!,
                  fit: BoxFit.cover,
                ),

                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.4),
                        Colors.black.withOpacity(0.9),
                      ],
                      stops: const [0.0, 0.65, 1.0],
                    ),
                  ),
                ),

                // Text Content at bottom
                // Padding(
                //   padding: EdgeInsets.all(20.w),
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     mainAxisAlignment: MainAxisAlignment.end,
                //     children: [
                //       Text(
                //         item['title']!,
                //         style: TextStyle(
                //           color: Colors.white,
                //           fontSize: 19.sp,
                //           fontWeight: FontWeight.bold,
                //           height: 1.1,
                //         ),
                //         maxLines: 1,
                //         overflow: TextOverflow.ellipsis,
                //       ),
                //       SizedBox(height: 6.h),
                //       Text(
                //         item['subtitle']!,
                //         style: TextStyle(
                //           color: Colors.white.withOpacity(0.85),
                //           fontSize: 14.sp,
                //         ),
                //         maxLines: 1,
                //         overflow: TextOverflow.ellipsis,
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
