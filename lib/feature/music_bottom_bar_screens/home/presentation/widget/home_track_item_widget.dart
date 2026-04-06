part of 'widget.dart';

// Track List Item Widget
class HomeTrackListItemWidget extends StatelessWidget {
  const HomeTrackListItemWidget({
    required this.item,
    required this.onPlay,
    super.key,
  });
  final HomeMusicItemModel item;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: Colors.grey.withValues(alpha: 0.1),
        ),
        child: ListTile(
          leading: Container(
            width: 50.w,
            height: 50.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              image: DecorationImage(
                image: NetworkImage(item.image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          title: Text(
            item.title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14.sp,
            ),
          ),
          subtitle: Text(
            item.subtitle,
            style: TextStyle(
              fontSize: 12.sp,
              color: Colors.grey,
            ),
          ),
          trailing: GestureDetector(
            onTap: onPlay,
            child: const Icon(Icons.play_circle_fill),
          ),
        ),
      ),
    );
  }
}
