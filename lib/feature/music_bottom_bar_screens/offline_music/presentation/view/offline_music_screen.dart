import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:music_beats/export/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/entities/offline_song_entity.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/offline_music_provider.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/delete_offline_song_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/domain/usecases/import_offline_songs_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/presentation/extensions/offline_song_extension.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/presentation/providers/offline_music_notifier.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/offline_music/presentation/widget/widget.dart';
import 'package:music_beats/feature/music_player/domain/music_player_provider.dart';
import 'package:music_beats/feature/skelton/providers/global_playlist_provider.dart';
import 'package:path/path.dart' as p;

enum OfflineMusicSortMode {
  latestFirst,
  titleAZ,
}

class OfflineMusicScreen extends ConsumerStatefulWidget {
  const OfflineMusicScreen({super.key});

  @override
  ConsumerState<OfflineMusicScreen> createState() => _OfflineMusicScreenState();
}

class _OfflineMusicScreenState extends ConsumerState<OfflineMusicScreen> {
  OfflineMusicSortMode _sortMode = OfflineMusicSortMode.latestFirst;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final offlineSongsAsync = ref.watch(offlineSongsProvider);
    final totalStorageAsync = ref.watch(totalStorageUsedProvider);

    return offlineSongsAsync.when(
      loading: () => _buildLoadingState(theme),
      error: (error, stackTrace) => _buildErrorState(theme, error),
      data: (offlineSongs) {
        final sortedOfflineSongs = _sortOfflineSongs(offlineSongs);

        return totalStorageAsync.when(
          loading: () => _buildLoadingState(theme),
          error: (error, stackTrace) => _buildErrorState(theme, error),
          data: (totalStorage) {
            return CustomScrollView(
              slivers: [
                CustomAppBar(
                  title: 'Offline',
                  automaticallyImplyLeading: false,
                  actions: [
                    GestureDetector(
                      onTap: () => _importDeviceAudio(context),
                      child: Padding(
                        padding: EdgeInsets.only(right: 16.w),
                        child: Icon(
                          LucideIcons.folderOpen,
                          size: 22.sp,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    GestureDetector(
                      onTap: () => _repairLibrary(context),
                      child: Padding(
                        padding: EdgeInsets.only(right: 16.w),
                        child: Icon(
                          LucideIcons.wrench,
                          size: 24.sp,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    GestureDetector(
                      onTap: () => _showDeleteAllConfirmation(context, theme),
                      child: Padding(
                        padding: EdgeInsets.only(right: 16.w),
                        child: Icon(
                          LucideIcons.trash2,
                          size: 22.sp,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(16.w),
                    child: StorageInfoCard(
                      storageSizeUsed: '${totalStorage.toStringAsFixed(1)} MB',
                      totalStorageCapacity: '500 MB',
                      progressPercentage: (totalStorage / 500).clamp(0.0, 1.0),
                    ),
                  ),
                ),
                if (offlineSongs.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 8.h),
                      child: _buildSortControls(theme),
                    ),
                  ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 12.h,
                    ),
                    child: Text(
                      offlineSongs.isEmpty
                          ? 'Downloaded Song (0)'
                          : 'Downloaded Songs (${sortedOfflineSongs.length})',
                      style: theme.textTheme.headlineSmall,
                    ),
                  ),
                ),
                if (sortedOfflineSongs.isEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 32.h),
                      child: Column(
                        children: [
                          Icon(
                            LucideIcons.music,
                            size: 48.sp,
                            color: theme.colorScheme.outline,
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            'No Offline Songs',
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'Import device audio files to save them in the app',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  )
                else
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final song = sortedOfflineSongs[index];
                        return Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 8.h,
                          ),
                          child: GestureDetector(
                            onTap: () => _showSongDetailsBottomSheet(
                              context,
                              song,
                              theme,
                            ),
                            child: OfflineSongCard(
                              title: song.title,
                              artist: song.artist,
                              size: song.fileSize,
                              badgeText: song.isDuplicate
                                  ? 'Already imported'
                                  : null,
                              onTap: () => _playSong(
                                context,
                                song,
                                playlistSource: sortedOfflineSongs,
                                tappedIndex: index,
                              ),
                            ),
                          ),
                        );
                      },
                      childCount: sortedOfflineSongs.length,
                    ),
                  ),
                Consumer(
                  builder: (context, ref, child) {
                    final globalPlaylistSpace = ref.watch(
                      globalPlaylistProvider,
                    );
                    return SliverToBoxAdapter(
                      child: SizedBox(
                        height: globalPlaylistSpace.isNotEmpty ? 80.h : 0,
                      ),
                    );
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildLoadingState(ThemeData theme) {
    return CustomScrollView(
      slivers: [
        const CustomAppBar(
          title: 'Offline',
          automaticallyImplyLeading: false,
        ),
        SliverFillRemaining(
          child: Center(
            child: CircularProgressIndicator(color: theme.colorScheme.primary),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorState(ThemeData theme, Object error) {
    return CustomScrollView(
      slivers: [
        const CustomAppBar(
          title: 'Offline',
          automaticallyImplyLeading: false,
        ),
        SliverFillRemaining(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    LucideIcons.alertCircle,
                    size: 48.sp,
                    color: theme.colorScheme.error,
                  ),
                  SizedBox(height: 16.h),
                  Text(
                    'Error Loading Songs',
                    style: theme.textTheme.bodyLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    error.toString(),
                    style: theme.textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSortControls(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sort by',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 10.h),
        Wrap(
          spacing: 10.w,
          runSpacing: 10.h,
          children: [
            ChoiceChip(
              label: const Text('Latest first'),
              selected: _sortMode == OfflineMusicSortMode.latestFirst,
              onSelected: (_) {
                setState(() {
                  _sortMode = OfflineMusicSortMode.latestFirst;
                });
              },
            ),
            ChoiceChip(
              label: const Text('Title A-Z'),
              selected: _sortMode == OfflineMusicSortMode.titleAZ,
              onSelected: (_) {
                setState(() {
                  _sortMode = OfflineMusicSortMode.titleAZ;
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  List<OfflineSongEntity> _sortOfflineSongs(List<OfflineSongEntity> songs) {
    final sortedSongs = List<OfflineSongEntity>.of(songs);

    switch (_sortMode) {
      case OfflineMusicSortMode.latestFirst:
        sortedSongs.sort((a, b) {
          final dateCompare = b.dateAdded.compareTo(a.dateAdded);
          if (dateCompare != 0) return dateCompare;
          return a.title.toLowerCase().compareTo(b.title.toLowerCase());
        });
        break;
      case OfflineMusicSortMode.titleAZ:
        sortedSongs.sort((a, b) {
          final titleCompare = a.title.toLowerCase().compareTo(
            b.title.toLowerCase(),
          );
          if (titleCompare != 0) return titleCompare;
          return b.dateAdded.compareTo(a.dateAdded);
        });
        break;
    }

    return sortedSongs;
  }

  void _showSongDetailsBottomSheet(
    BuildContext context,
    OfflineSongEntity song,
    ThemeData theme,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.7,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(16.w),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  song.title,
                  style: theme.textTheme.headlineSmall,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8.h),
                Text(
                  song.artist,
                  style: theme.textTheme.bodyMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 24.h),
                _MetadataRow('Album:', song.album),
                _MetadataRow(
                  'Duration:',
                  '${song.duration.inMinutes}:${(song.duration.inSeconds % 60).toString().padLeft(2, '0')}',
                ),
                _MetadataRow('File Size:', song.fileSize),
                _MetadataRow('Downloaded:', _formatDate(song.dateAdded)),
                _MetadataRow('File Path:', song.filePath),
                SizedBox(height: 24.h),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          _playSong(context, song);
                          Navigator.pop(context);
                        },
                        child: const Text('Play'),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          _deleteSong(context, song);
                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.colorScheme.error,
                        ),
                        child: const Text('Delete'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _playSong(
    BuildContext context,
    OfflineSongEntity offlineSong, {
    List<OfflineSongEntity>? playlistSource,
    int? tappedIndex,
  }) async {
    try {
      final sourceSongs =
          playlistSource ??
          _sortOfflineSongs(
            ref.read(offlineSongsProvider).asData?.value ??
                const <OfflineSongEntity>[],
          );

      final playlistSongs = sourceSongs
          .map((song) => song.toMusicPlayerSong())
          .toList();

      if (playlistSongs.isEmpty) {
        throw Exception('No songs available in offline playlist');
      }

      final resolvedIndex =
          tappedIndex ??
          sourceSongs.indexWhere((song) => song.id == offlineSong.id);
      final safeIndex =
          resolvedIndex >= 0 && resolvedIndex < playlistSongs.length
          ? resolvedIndex
          : 0;

      final selectedSong = playlistSongs[safeIndex];

      // Keep global mini player playlist in sync with currently opened list.
      ref
          .read(globalPlaylistProvider.notifier)
          .setPlaylist(playlistSongs, safeIndex);

      await ref
          .read(musicPlayerProvider.notifier)
          .initializeWithPlaylist(playlistSongs, selectedSong);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error playing song: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _deleteSong(
    BuildContext context,
    OfflineSongEntity offlineSong,
  ) async {
    try {
      final deleteUseCase = ref.read(deleteOfflineSongUseCaseProvider);
      final result = await deleteUseCase(
        DeleteOfflineSongParams(song: offlineSong),
      );

      result.fold(
        (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${failure.message}'),
              backgroundColor: Colors.red,
            ),
          );
        },
        (success) {
          if (success) {
            // Refresh both songs and storage using single notifier
            ref.read(offlineMusicProvider.notifier).refreshAll();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Deleted: ${offlineSong.title}')),
            );
          }
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _showDeleteAllConfirmation(
    BuildContext context,
    ThemeData theme,
  ) async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Clear All Offline'),
        content: const Text(
          'Are you sure you want to delete all offline songs?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _deleteAllSongs(context);
            },
            child: Text(
              'Delete All',
              style: TextStyle(color: theme.colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _deleteAllSongs(BuildContext context) async {
    try {
      final deleteAllUseCase = ref.read(deleteAllOfflineSongsUseCaseProvider);
      final result = await deleteAllUseCase();

      result.fold(
        (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error: ${failure.message}'),
              backgroundColor: Colors.red,
            ),
          );
        },
        (success) {
          if (success) {
            // Refresh both songs and storage using single notifier
            ref.read(offlineMusicProvider.notifier).refreshAll();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('All offline songs deleted')),
            );
          }
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _importDeviceAudio(BuildContext context) async {
    try {
      final pickerResult = await FilePicker.platform.pickFiles(
        allowMultiple: true,
        type: FileType.custom,
        allowedExtensions: const ['mp3', 'm4a', 'aac', 'wav', 'flac', 'ogg'],
        withData: false,
      );

      if (pickerResult == null || pickerResult.files.isEmpty) {
        return;
      }

      final sourcePaths = pickerResult.files
          .map((file) => file.path)
          .whereType<String>()
          .toList();

      if (sourcePaths.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No valid audio file paths found.')),
        );
        return;
      }

      final importUseCase = ref.read(importOfflineSongsUseCaseProvider);
      final result = await importUseCase(
        ImportOfflineSongsParams(sourcePaths: sourcePaths),
      );

      result.fold(
        (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Import failed: ${failure.message}'),
              backgroundColor: Colors.red,
            ),
          );
        },
        (importResult) {
          ref.read(offlineMusicProvider.notifier).refreshAll();
          _showImportResultBottomSheet(context, importResult);
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Import error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _repairLibrary(BuildContext context) async {
    try {
      final repairUseCase = ref.read(repairOfflineLibraryUseCaseProvider);
      final result = await repairUseCase();

      result.fold(
        (failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Repair failed: ${failure.message}'),
              backgroundColor: Colors.red,
            ),
          );
        },
        (deletedCount) {
          ref.read(offlineMusicProvider.notifier).refreshAll();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Repair completed: removed $deletedCount orphan metadata file(s)',
              ),
            ),
          );
        },
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Repair error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showImportResultBottomSheet(
    BuildContext context,
    ImportOfflineSongsResult result,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.65,
        maxChildSize: 0.9,
        minChildSize: 0.45,
        builder: (context, scrollController) => Container(
          padding: EdgeInsets.all(16.w),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Import Summary',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    Expanded(
                      child: _summaryTile(
                        context,
                        label: 'Imported',
                        value: result.importedCount.toString(),
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: _summaryTile(
                        context,
                        label: 'Skipped',
                        value: result.skippedCount.toString(),
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                if (result.alreadyImportedSongs.isNotEmpty) ...[
                  Text(
                    'Already imported',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: 8.h),
                  ...result.alreadyImportedSongs.map(
                    (song) => Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: OfflineSongCard(
                        title: song.title,
                        artist: song.artist,
                        size: song.fileSize,
                        badgeText: 'Already imported',
                        onTap: () {},
                      ),
                    ),
                  ),
                  SizedBox(height: 12.h),
                ],
                if (result.importedSongs.isNotEmpty) ...[
                  Text(
                    'Imported now',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: 8.h),
                  ...result.importedSongs.map(
                    (song) => Padding(
                      padding: EdgeInsets.only(bottom: 10.h),
                      child: OfflineSongCard(
                        title: song.title,
                        artist: song.artist,
                        size: song.fileSize,
                        onTap: () {},
                      ),
                    ),
                  ),
                ],
                if (result.skippedPaths.isNotEmpty) ...[
                  SizedBox(height: 12.h),
                  Text(
                    'Skipped files',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: 8.h),
                  ...result.skippedPaths.map(
                    (path) => Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: Text(
                        p.basename(path),
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryTile(
    BuildContext context, {
    required String label,
    required String value,
    required Color color,
  }) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: theme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class _MetadataRow extends StatelessWidget {
  const _MetadataRow(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100.w,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: Text(
              value,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
