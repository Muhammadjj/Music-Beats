part of 'widgets.dart';

/// Queue Bottom Sheet Widget
/// Location: lib/feature/music_player/presentation/widgets/
/// Displays current playlist queue
class QueueBottomSheet extends StatelessWidget {
  const QueueBottomSheet({
    required this.playlist,
    required this.currentIndex,
    required this.onSongTap,
    required this.onClose,
    super.key,
  });

  /// Playlist queue: List<MusicPlayerSongModel> from lib/feature/music_player/domain/models/
  final List<MusicPlayerSongModel> playlist;
  final int currentIndex;
  final ValueChanged<int> onSongTap;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: theme.scaffoldBackgroundColor,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          ),
          child: Column(
            children: [
              /// Handle
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Container(
                  width: 40.w,
                  height: 4.h,
                  decoration: BoxDecoration(
                    color: theme.dividerColor,
                    borderRadius: BorderRadius.circular(2.r),
                  ),
                ),
              ),

              /// Header
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Queue (${playlist.length})',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Unageo',
                        color: theme.textTheme.headlineSmall?.color,
                      ),
                    ),
                    IconButton(
                      icon: Icon(LucideIcons.x, size: 20.sp),
                      onPressed: onClose,
                    ),
                  ],
                ),
              ),

              /// Queue List
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: playlist.length,
                  itemBuilder: (context, index) {
                    final song = playlist[index];
                    final isCurrentSong = index == currentIndex;

                    return GestureDetector(
                      onTap: () => onSongTap(index),
                      child: Container(
                        margin: EdgeInsets.only(bottom: 8.h),
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: isCurrentSong
                              ? theme.primaryColor.withValues(alpha: 0.1)
                              : theme.cardColor,
                          borderRadius: BorderRadius.circular(12.r),
                          border: isCurrentSong
                              ? Border.all(
                                  color: theme.primaryColor,
                                  width: 2.w,
                                )
                              : null,
                        ),
                        child: Row(
                          children: [
                            /// Song Number / Playing Indicator
                            if (isCurrentSong)
                              Icon(
                                LucideIcons.play,
                                size: 20.sp,
                                color: theme.primaryColor,
                              )
                            else
                              Text(
                                '${index + 1}',
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: theme.textTheme.bodySmall?.color,
                                ),
                              ),
                            SizedBox(width: 12.w),

                            /// Album Art Thumbnail
                            Container(
                              width: 40.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                image: DecorationImage(
                                  image: NetworkImage(song.albumArtUrl),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            SizedBox(width: 12.w),

                            /// Song Info
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    song.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 13.sp,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: 'Unageo',
                                      color: isCurrentSong
                                          ? theme.primaryColor
                                          : theme.textTheme.bodyMedium?.color,
                                    ),
                                  ),
                                  Text(
                                    song.artist,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 11.sp,
                                      fontWeight: FontWeight.w400,
                                      fontFamily: 'ReThink-Sans',
                                      color: theme.textTheme.bodySmall?.color,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            /// Duration
                            Text(
                              _formatDuration(song.duration),
                              style: TextStyle(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w400,
                                fontFamily: 'ReThink-Sans',
                                color: theme.textTheme.bodySmall?.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}
