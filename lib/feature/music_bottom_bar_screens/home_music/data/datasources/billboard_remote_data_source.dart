// ignore_for_file: constant_identifier_names

import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:html/dom.dart';
import 'package:html/parser.dart' show parse;
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

//! Billboard Chart URLs
class BillboardChartLinks {
  static const String HOT_100 = 'https://www.billboard.com/charts/hot-100/';
  static const String BILLBOARD_200 =
      'https://www.billboard.com/charts/billboard-200/';
  static const String STREAMING_SONGS =
      'https://www.billboard.com/charts/streaming-songs/';
  static const String DIGITAL_SONG_SALES =
      'https://www.billboard.com/charts/digital-song-sales/';
}

//! Billboard Data Source Interface
abstract class BillboardRemoteDataSource {
  Future<Either<Failure, List<BillboardChartItem>>> getHot100();
  Future<Either<Failure, List<BillboardChartItem>>> getBillboard200();
  Future<Either<Failure, List<BillboardChartItem>>> getStreamingSongs();
}

//! Implementation
class BillboardRemoteDataSourceImpl implements BillboardRemoteDataSource {
  BillboardRemoteDataSourceImpl(this._apiService);

  final ApiService _apiService;

  static const String _userAgent =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.3';

  @override
  Future<Either<Failure, List<BillboardChartItem>>> getHot100() async {
    return _fetchBillboardChart(BillboardChartLinks.HOT_100, 'Hot 100');
  }

  @override
  Future<Either<Failure, List<BillboardChartItem>>> getBillboard200() async {
    return _fetchBillboardChart(
      BillboardChartLinks.BILLBOARD_200,
      'Billboard 200',
    );
  }

  @override
  Future<Either<Failure, List<BillboardChartItem>>> getStreamingSongs() async {
    return _fetchBillboardChart(
      BillboardChartLinks.STREAMING_SONGS,
      'Streaming Songs',
    );
  }

  //! Core Scraping Function with Clean Architecture Error Handling
  Future<Either<Failure, List<BillboardChartItem>>> _fetchBillboardChart(
    String chartUrl,
    String chartName,
  ) async {
    try {
      final result = await _apiService.get<Response<dynamic>>(
        chartUrl,
        options: Options(
          headers: {
            'User-Agent': _userAgent,
            'Accept': 'text/html,application/xhtml+xml',
            'Accept-Language': 'en-US,en;q=0.9',
          },
          receiveTimeout: const Duration(seconds: 15),
          responseType: ResponseType.plain,
        ),
      );

      final response = result.fold((failure) => null, (res) => res);
      if (response == null) {
        return left(
          ServerFailure(code: 500, message: 'Failed to fetch $chartName'),
        );
      }

      if (response.statusCode != 200) {
        // log(
        //   'Billboard API Error: Status ${response.statusCode}',
        //   name: 'Billboard',
        // );
        return left(
          ServerFailure(
            code: response.statusCode ?? 500,
            message: 'Billboard API returned status ${response.statusCode}',
          ),
        );
      }

      final document = parse((response.data ?? '').toString());
      final chartItems = <BillboardChartItem>[];

      //! Parse chart rows
      final rows = document.querySelectorAll(
        '.o-chart-results-list-row-container',
      );

      for (var i = 0; i < rows.length && i < 50; i++) {
        try {
          final item = rows[i];
          final row = item.querySelector('ul.o-chart-results-list-row');

          if (row == null) continue;

          final attributes = row.querySelectorAll('li');
          if (attributes.isEmpty) continue;

          //! Extract Image
          final img = attributes[1].querySelector('img');
          var imageUrl =
              img?.attributes['data-lazy-src'] ?? img?.attributes['src'] ?? '';

          if (imageUrl.isEmpty || imageUrl.contains('lazyload-fallback.gif')) {
            imageUrl =
                'https://www.billboard.com/wp-content/themes/vip/pmc-billboard-2021/assets/app/icons/icon-512x512.png';
          } else {
            imageUrl = imageUrl.replaceAll(
              RegExp(r'(\d+x\d+)\.jpg$'),
              '180x180.jpg',
            );
          }

          //! Extract Title & Artist
          final titleElement = attributes[3].querySelector('h3.c-title');
          final artistElement = attributes[3].querySelector('span.c-label');

          final title = titleElement?.text.trim() ?? 'Unknown';
          final artist = artistElement?.text.trim() ?? 'Unknown Artist';

          //! Extract Rank
          final rankElement = attributes[0].text.trim();
          final rank = int.tryParse(rankElement) ?? (i + 1);

          //! Extract Status
          final status = _extractStatus(item);

          chartItems.add(
            BillboardChartItem(
              rank: rank,
              title: title,
              artist: artist,
              imageUrl: imageUrl,
              status: status,
              chartName: chartName,
            ),
          );
        } catch (e) {
          log('Error parsing row: $e', name: 'Billboard');
          continue;
        }
      }

      if (chartItems.isEmpty) {
        // log('No songs found in $chartName', name: 'Billboard');
        return left(
          ServerFailure(
            code: 204,
            message: 'No songs found in $chartName',
          ),
        );
      }

      // log(
      //   '✅ Successfully fetched $chartName: ${chartItems.length} songs',
      //   name: 'Billboard',
      // );
      return right(chartItems);
    } on DioException catch (e) {
      log('❌ Dio Error: ${e.message}', name: 'Billboard', error: e);
      return left(
        ServerFailure(
          code: e.response?.statusCode ?? 500,
          message: e.message ?? 'Network error while fetching $chartName',
        ),
      );
    } catch (e) {
      log(
        '❌ Error fetching Billboard $chartName: $e',
        name: 'Billboard',
        error: e,
      );
      return left(
        ServerFailure(
          code: 500,
          message: 'Error fetching $chartName: $e',
        ),
      );
    }
  }

  //! Extract Chart Status (UP, DOWN, NEW, etc)
  String _extractStatus(Element element) {
    try {
      //! Check SVG for status indicator
      final svg = element.querySelector('svg');
      if (svg != null) {
        final g = svg.querySelector('g');
        if (g != null) {
          final dataName = g.attributes['data-name'] ?? '';
          if (dataName.contains('7171')) return 'DOWN';
          if (dataName.contains('7170')) return 'UP';
          if (dataName.contains('3')) return 'SAME';
        }
      }

      //! Check for NEW/RE-ENTRY status
      final statusSpans = element.querySelectorAll('span');
      for (final span in statusSpans) {
        final text = span.text.trim().toLowerCase();
        if (text.contains('new')) return 'NEW';
        if (text.contains('re-entry')) return 'REENTRY';
      }

      return 'SAME';
    } catch (e) {
      return 'UNKNOWN';
    }
  }
}

//! Billboard Chart Item Model
class BillboardChartItem {
  // JioSaavn, YouTube, or Not Available

  BillboardChartItem({
    required this.rank,
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.status,
    required this.chartName,
  });
  final int rank;
  final String title;
  final String artist;
  final String imageUrl;
  final String status; // UP, DOWN, NEW, etc
  final String chartName;
  String? songUrl; // Will be filled by YouTube/JioSaavn
  String source = 'Not Available';

  //! Convert to HomeMusicTrackModel for playback
  HomeMusicTrackModel toTrackModel() {
    return HomeMusicTrackModel(
      id: '$rank-${title.hashCode}',
      title: title,
      artist: artist,
      album: chartName,
      imageUrl: imageUrl,
      duration: 180, // Default duration
      songId: '$rank-${title.hashCode}',
      downloadUrl: songUrl ?? '',
    );
  }

  //! Copy with new values
  BillboardChartItem copyWith({
    String? songUrl,
    String? source,
  }) {
    return BillboardChartItem(
        rank: rank,
        title: title,
        artist: artist,
        imageUrl: imageUrl,
        status: status,
        chartName: chartName,
      )
      ..songUrl = songUrl ?? this.songUrl
      ..source = source ?? this.source;
  }
}
