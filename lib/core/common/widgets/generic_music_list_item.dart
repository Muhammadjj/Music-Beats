import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons/lucide_icons.dart';

/// Generic Music List Item Widget
/// Displays a single music track/chart item with image, title, and subtitle
class GenericMusicListItem extends StatelessWidget {
  const GenericMusicListItem({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.onTap,
    required this.onPlayTap,
    this.trailingIcon,
    this.showPlayButton = true,
    super.key,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final void Function() onTap;
  final void Function() onPlayTap;
  final IconData? trailingIcon;
  final bool showPlayButton;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        padding: EdgeInsets.all(12.w),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.grey[900]
              : Colors.grey[200],
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Row(
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8.r),
              child: Image.network(
                imageUrl,
                width: 60.w,
                height: 60.h,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                      color: Colors.grey[400],
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: const Icon(LucideIcons.music),
                  );
                },
              ),
            ),
            SizedBox(width: 12.w),
            // Text Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11.sp,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            // Play/Trailing Button
            if (showPlayButton)
              IconButton(
                icon: Icon(
                  trailingIcon ?? LucideIcons.play,
                  size: 18.sp,
                  color: Colors.blue,
                ),
                onPressed: onPlayTap,
              ),
          ],
        ),
      ),
    );
  }
}
