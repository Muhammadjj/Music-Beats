part of 'widgets.dart';

class AlbumArtworkDisplay extends StatelessWidget {
  const AlbumArtworkDisplay({
    required this.song,
    this.showBackgroundBlur = true,
    super.key,
  });
  final MusicPlayerSongModel song;
  final bool showBackgroundBlur;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Positioned(
    //           top: 0,
    //           left: 0,
    //           right: 0,
    //           height: 280.h,
    //           child: ClipRRect(
    //             borderRadius: BorderRadius.circular(20.r),
    //             child: Container(
    //               decoration: BoxDecoration(
    //                 image: DecorationImage(
    //                   image: NetworkImage(song.albumArtUrl),
    //                   fit: BoxFit.cover,
    //                 ),
    //               ),
    //               child: BackdropFilter(
    //                 filter: ui.ImageFilter.blur(
    //                   sigmaX: showBackgroundBlur ? 10 : 0,
    //                   sigmaY: showBackgroundBlur ? 10 : 0,
    //                 ),
    //                 child: Container(
    //                   color: Colors.black.withValues(alpha: 0.4),
    //                 ),
    //               ),
    //             ),
    //           ),
    //         ),

    return Center(
      child: Hero(
        tag: 'album-art-${song.id}',
        child: Container(
          width: 280.w,
          height: 280.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 30.r,
                spreadRadius: 8.r,
                offset: Offset(0, 10.h),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20.r),
            child: Image.network(
              song.albumArtUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: BoxDecoration(
                    color: theme.primaryColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Center(
                    child: Icon(
                      LucideIcons.music,
                      size: 80.sp,
                      color: theme.primaryColor,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class SongInfoDisplay extends StatelessWidget {
  const SongInfoDisplay({
    required this.title,
    required this.artist,
    required this.album,
    this.isMarquee = true,
    super.key,
  });
  final String title;
  final String artist;
  final String album;
  final bool isMarquee;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        /// Song Title
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            fontFamily: 'Unageo',
            color: theme.textTheme.headlineSmall?.color,
          ),
        ),
        SizedBox(height: 8.h),

        /// Artist Name
        Text(
          artist,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            fontFamily: 'ReThink-Sans',
            color: theme.textTheme.bodyMedium?.color,
          ),
        ),
        SizedBox(height: 4.h),

        /// Album Name
        Text(
          album,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            fontFamily: 'ReThink-Sans',
            color: theme.textTheme.bodySmall?.color?.withValues(alpha: 0.7),
          ),
        ),
      ],
    );
  }
}
