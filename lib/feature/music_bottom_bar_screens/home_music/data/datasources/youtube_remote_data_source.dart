import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:music_beats/core/network/export.dart';

//! YouTube Data Source for fetching song URLs
abstract class YouTubeDataSource {
  Future<String?> searchSongUrl(String title, String artist);
}

class YouTubeDataSourceImpl implements YouTubeDataSource {
  YouTubeDataSourceImpl(this._apiService);

  final ApiService _apiService;
  static const String _baseUrl =
      'https://www.youtube.com/results?search_query=';

  @override
  Future<String?> searchSongUrl(String title, String artist) async {
    try {
      //! Construct search query
      final searchQuery = '$title $artist official audio';
      final encodedQuery = Uri.encodeComponent(searchQuery);
      final searchUrl = '$_baseUrl$encodedQuery';

      // log('Searching YouTube for: $searchQuery', name: 'YouTube');

      final result = await _apiService.get<Response<dynamic>>(
        searchUrl,
        options: Options(
          headers: {
            'User-Agent':
                'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
            'Accept': 'text/html,application/xhtml+xml',
          },
          responseType: ResponseType.plain,
        ),
      );

      final response = result.fold((failure) => null, (res) => res);
      if (response == null) {
        // log('YouTube request failed', name: 'YouTube');
        return null;
      }

      if (response.statusCode == 200) {
        //! Parse response to find first video ID
        final videoId = _extractVideoId((response.data ?? '').toString());
        if (videoId != null && videoId.isNotEmpty) {
          final url = 'https://www.youtube.com/watch?v=$videoId';
          // log('Found YouTube URL: $url', name: 'YouTube');
          return url;
        }
      }

      // log('No YouTube URL found for: $searchQuery', name: 'YouTube');
      return null;
    } catch (e) {
      log('Error searching YouTube: $e', name: 'YouTube');
      return null;
    }
  }

  //! Extract video ID from YouTube HTML response
  String? _extractVideoId(String html) {
    try {
      //! Method 1: Look for watch?v= pattern
      final pattern = RegExp(r'watch\?v=([a-zA-Z0-9_-]{11})');
      final match = pattern.firstMatch(html);

      if (match != null && match.groupCount >= 1) {
        return match.group(1);
      }

      //! Method 2: Look for /vi/ pattern (thumbnail URL)
      final viPattern = RegExp(r'/vi/([a-zA-Z0-9_-]{11})');
      final viMatch = viPattern.firstMatch(html);

      if (viMatch != null && viMatch.groupCount >= 1) {
        return viMatch.group(1);
      }

      return null;
    } catch (e) {
      log('Error extracting video ID: $e', name: 'YouTube');
      return null;
    }
  }
}

//! Helper class for song URL enrichment
class SongUrlEnricher {
  final YouTubeDataSource _youtubeDataSource;

  SongUrlEnricher(this._youtubeDataSource);

  /// Get YouTube URL for a song, with fallback
  Future<String?> getYouTubeUrl(String title, String artist) async {
    try {
      final url = await _youtubeDataSource.searchSongUrl(title, artist);
      return url;
    } catch (e) {
      log('Error getting YouTube URL: $e', name: 'SongUrlEnricher');
      return null;
    }
  }

  /// Construct YouTube watch URL directly (if you have video ID)
  String constructWatchUrl(String videoId) {
    return 'https://www.youtube.com/watch?v=$videoId';
  }
}
