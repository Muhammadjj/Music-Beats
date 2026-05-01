import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/datasources/billboard_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/datasources/jiosaavn_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/datasources/youtube_remote_data_source.dart';

//! Providers for data sources
final billboardDataSourceProvider = Provider<BillboardRemoteDataSource>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return BillboardRemoteDataSourceImpl(apiService);
});

final youtubeDataSourceProvider = Provider<YouTubeDataSource>((ref) {
  final apiService = ref.watch(apiServiceProvider);
  return YouTubeDataSourceImpl(apiService);
});

//! Billboard Charts Notifier
class BillboardChartsNotifier
    extends StateNotifier<AsyncValue<List<BillboardChartItem>>> {
  BillboardChartsNotifier(this._ref) : super(const AsyncValue.loading());

  final Ref _ref;

  Future<void> fetchSongs(String chartId) async {
    state = const AsyncValue.loading();
    try {
      final billboardDataSource = _ref.watch(billboardDataSourceProvider);
      final jioSaavnDataSource = _ref.watch(jioSaavnDataSourceProvider);
      final youtubeDataSource = _ref.watch(youtubeDataSourceProvider);

      // log('Fetching Billboard chart: $chartId', name: 'Billboard');

      //! Step 1: Fetch from Billboard
      final billboardResult = await billboardDataSource.getHot100();

      //! Handle Either result
      final chartItems = billboardResult.fold(
        (failure) {
          log('Failed to fetch Billboard: $failure', name: 'Billboard');
          return <BillboardChartItem>[];
        },
        (items) => items,
      );

      if (chartItems.isEmpty) {
        log('No Billboard data fetched', name: 'Billboard');
        state = const AsyncValue.data([]);
        return;
      }

      // log(
      //   'Fetched ${chartItems.length} songs from Billboard',
      //   name: 'Billboard',
      // );

      //! Step 2: Enrich each song with URL (JioSaavn first, then YouTube)
      final enrichedItems = <BillboardChartItem>[];

      for (final item in chartItems) {
        try {
          //! Try JioSaavn first
          final jioSaavnTrack = await jioSaavnDataSource
              .searchSongByTitleAndArtist(
                item.title,
                item.artist,
              );

          if (jioSaavnTrack != null && jioSaavnTrack.downloadUrl.isNotEmpty) {
            enrichedItems.add(
              item.copyWith(
                songUrl: jioSaavnTrack.downloadUrl,
                source: 'JioSaavn',
              ),
            );
            // log('Found on JioSaavn: ${item.title}', name: 'Billboard');
            continue;
          }

          //! If JioSaavn fails, try YouTube
          final youtubeUrl = await youtubeDataSource.searchSongUrl(
            item.title,
            item.artist,
          );

          if (youtubeUrl != null && youtubeUrl.isNotEmpty) {
            enrichedItems.add(
              item.copyWith(
                songUrl: youtubeUrl,
                source: 'YouTube',
              ),
            );
            log('Found on YouTube: ${item.title}', name: 'Billboard');
            continue;
          }

          //! If both fail, add without URL
          enrichedItems.add(item);
          // log('Not found: ${item.title}', name: 'Billboard');
        } catch (e) {
          log('Error enriching ${item.title}: $e', name: 'Billboard', error: e);
          enrichedItems.add(item);
        }
      }

      log(
        'Successfully enriched ${enrichedItems.length} songs',
        name: 'Billboard',
      );
      state = AsyncValue.data(enrichedItems);
    } catch (e) {
      log('Error in BillboardChartsNotifier: $e', name: 'Billboard', error: e);
      state = AsyncValue.error(e.toString(), StackTrace.current);
    }
  }
}

//! Billboard Hot 100 Provider - StateNotifierProvider for GenericAlbumSongsScreen
final billboardHot100Provider =
    StateNotifierProvider<
      BillboardChartsNotifier,
      AsyncValue<List<BillboardChartItem>>
    >((ref) {
      return BillboardChartsNotifier(ref);
    });

//! Billboard 200 Provider
final billboardTop200Provider = FutureProvider<List<BillboardChartItem>>((
  ref,
) async {
  try {
    final billboardDataSource = ref.watch(billboardDataSourceProvider);
    final jioSaavnDataSource = ref.watch(jioSaavnDataSourceProvider);
    final youtubeDataSource = ref.watch(youtubeDataSourceProvider);

    log('Fetching Billboard 200...', name: 'Billboard');

    final billboardResult = await billboardDataSource.getBillboard200();

    //! Handle Either result
    final chartItems = billboardResult.fold(
      (failure) {
        log('Failed to fetch Billboard 200: $failure', name: 'Billboard');
        return <BillboardChartItem>[];
      },
      (items) => items,
    );

    if (chartItems.isEmpty) {
      return [];
    }

    final enrichedItems = <BillboardChartItem>[];

    for (final item in chartItems) {
      try {
        final jioSaavnTrack = await jioSaavnDataSource
            .searchSongByTitleAndArtist(
              item.title,
              item.artist,
            );

        if (jioSaavnTrack != null && jioSaavnTrack.downloadUrl.isNotEmpty) {
          enrichedItems.add(
            item.copyWith(
              songUrl: jioSaavnTrack.downloadUrl,
              source: 'JioSaavn',
            ),
          );
          continue;
        }

        final youtubeUrl = await youtubeDataSource.searchSongUrl(
          item.title,
          item.artist,
        );

        if (youtubeUrl != null && youtubeUrl.isNotEmpty) {
          enrichedItems.add(
            item.copyWith(
              songUrl: youtubeUrl,
              source: 'YouTube',
            ),
          );
          continue;
        }

        enrichedItems.add(item);
      } catch (e) {
        log('Error enriching ${item.title}: $e', name: 'Billboard', error: e);
        enrichedItems.add(item);
      }
    }

    return enrichedItems;
  } catch (e) {
    log('Error in billboardTop200Provider: $e', name: 'Billboard', error: e);
    return [];
  }
});

//! JioSaavn Data Source Provider (for reuse)
final jioSaavnDataSourceProvider = Provider<JioSaavnRemoteDataSource>((ref) {
  return JioSaavnRemoteDataSourceImpl();
});
