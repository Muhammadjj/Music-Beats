import 'dart:developer' as developer;
import 'dart:developer';

import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/entities/track_entity.dart';

class TrackModel extends TrackEntity {
  const TrackModel({
    required super.id,
    required super.title,
    required super.artist,
    required super.album,
    required super.imageUrl,
    required super.duration,
    required super.songId,
    required super.downloadUrl,
  });

  factory TrackModel.fromJson(Map<String, dynamic> json) {
    final data = (json['details'] is Map<String, dynamic>)
        ? json['details'] as Map<String, dynamic>
        : json;

    // DEBUG: Print first track's full structure
    if (json.toString().contains('song')) {
      // This means we got the first track
      developer.log(
        '🔍 RAW API DATA: $json',
        name: 'DEBUG-Raw-API',
      );
    }

    // Extract download URL from API response
    final downloadUrl = _extractDownloadUrl(data);
    final title = _safeString(data['song'] ?? data['title'] ?? 'Unknown');

    developer.log(
      '🎵 Track Created: "$title" | URL: ${downloadUrl.isEmpty ? '❌ EMPTY!' : '✅ ${downloadUrl.substring(0, downloadUrl.length < 50 ? downloadUrl.length : 50)}...'}',
      name: 'Track-Model',
    );

    return TrackModel(
      id: _safeString(data['id']),
      title: title,
      artist: _safeString(
        data['singers'] ??
            data['primary_artists'] ??
            data['artist'] ??
            'Unknown Artist',
      ),
      album: _safeString(data['album'] ?? 'Unknown Album'),
      imageUrl: _sanitizeImageUrl(
        _safeString(data['image'] ?? data['albumArt'] ?? ''),
      ),
      duration: int.tryParse((data['duration'] ?? '0').toString()) ?? 0,
      songId: _safeString(data['id']),
      downloadUrl: downloadUrl,
    );
  }

  static String _safeString(dynamic value) {
    if (value is String) return value;
    if (value == null) return '';
    return value.toString();
  }

  static String _sanitizeImageUrl(String url) {
    if (url.isEmpty) return '';
    return url.split('?').first;
  }

  /// Extract download URL from various possible fields in API response
  static String _extractDownloadUrl(Map<String, dynamic> data) {
    // 1. Try direct 'url' field (most common)
    if (data['url'] is String && (data['url'] as String).isNotEmpty) {
      final url = data['url'] as String;
      if (url.startsWith('http')) {
        developer.log('✅ Found URL in "url" field', name: 'URL-Extract');
        return url.split('?').first;
      }
    }

    // 2. Try quality-specific URLs (320kbps is best quality)
    final qualityFields = [
      '320kbps',
      '192kbps',
      '128kbps',
      '96kbps',
      '64kbps',
    ];

    for (final field in qualityFields) {
      if (data[field] is String) {
        final url = data[field] as String;
        if (url.isNotEmpty && url.startsWith('http')) {
          developer.log('✅ Found URL in "$field" field', name: 'URL-Extract');
          return url.split('?').first;
        }
      }
    }

    // 3. Try other URL field names
    final urlFields = [
      'downloadUrl',
      'song_url',
      'download_url',
      'link',
      'download_link',
      'song_link',
      'media_url',
      'songUrl',
      'playUrl',
      'play_url',
      'track_url',
      'track',
    ];

    for (final field in urlFields) {
      if (data[field] is String) {
        final url = data[field] as String;
        if (url.isNotEmpty && url.startsWith('http')) {
          developer.log('✅ Found URL in "$field" field', name: 'URL-Extract');
          return url.split('?').first;
        }
      }
    }

    // 4. Try nested structures
    if (data['download'] is Map<String, dynamic>) {
      final download = data['download'] as Map<String, dynamic>;
      for (final field in ['url', 'link', '320kbps', '128kbps']) {
        if (download[field] is String) {
          final url = download[field] as String;
          if (url.isNotEmpty && url.startsWith('http')) {
            developer.log(
              '✅ Found URL in "download.$field" field',
              name: 'URL-Extract',
            );
            return url.split('?').first;
          }
        }
      }
    }

    if (data['more_info'] is Map<String, dynamic>) {
      final moreInfo = data['more_info'] as Map<String, dynamic>;
      for (final field in ['url', 'song_url', '320kbps', '128kbps']) {
        if (moreInfo[field] is String) {
          final url = moreInfo[field] as String;
          if (url.isNotEmpty && url.startsWith('http')) {
            developer.log(
              '✅ Found URL in "more_info.$field" field',
              name: 'URL-Extract',
            );
            return url.split('?').first;
          }
        }
      }
    }

    // 5. Log available keys for debugging
    final relevantKeys = data.keys
        .where(
          (k) =>
              k.toString().toLowerCase().contains('url') ||
              k.toString().toLowerCase().contains('link') ||
              k.toString().toLowerCase().contains('download') ||
              k.toString().toLowerCase().contains('320') ||
              k.toString().toLowerCase().contains('128'),
        )
        .toList();

    developer.log(
      '❌ No URL found! Available URL-related keys: $relevantKeys',
      name: 'URL-Extract',
    );
    developer.log(
      'All data keys: ${data.keys.toList()}',
      name: 'URL-Extract-AllKeys',
    );

    // 5b. Raw scan - look for ANY value that looks like a URL
    developer.log(
      '⚠️ Starting raw scan for URLs in all values...',
      name: 'URL-Extract',
    );
    for (final key in data.keys) {
      final value = data[key];
      if (value is String && value.startsWith('http')) {
        developer.log(
          '✅ Found URL via raw scan in "$key" field',
          name: 'URL-Extract',
        );
        return value.split('?').first;
      }
    }

    // 6. Fallback demo URL for testing
    developer.log(
      '⚠️ Using FALLBACK URL (means API response missing music URLs)',
      name: 'URL-Extract',
    );
    return 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3';
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'artist': artist,
      'album': album,
      'imageUrl': imageUrl,
      'duration': duration,
      'songId': songId,
      'downloadUrl': downloadUrl,
    };
  }

  /// !Create a copy of this track with some fields replaced
  TrackModel copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    String? imageUrl,
    int? duration,
    String? songId,
    String? downloadUrl,
  }) {
    return TrackModel(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      imageUrl: imageUrl ?? this.imageUrl,
      duration: duration ?? this.duration,
      songId: songId ?? this.songId,
      downloadUrl: downloadUrl ?? this.downloadUrl,
    );
  }

  ///! Get formatted duration string (MM:SS)
  String get formattedDuration {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  bool get isValid => id.isNotEmpty && title.isNotEmpty && songId.isNotEmpty;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is TrackModel &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          songId == other.songId;

  @override
  int get hashCode => id.hashCode ^ songId.hashCode;
}
