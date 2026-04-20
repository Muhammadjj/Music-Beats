import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/entities/playlist_entity.dart';

class HomeMusicPlaylistModel extends PlaylistEntity {
  const HomeMusicPlaylistModel({
    required super.id,
    required super.title,
    required super.subtitle,
    required super.imageUrl,
    required super.url,
  });

  factory HomeMusicPlaylistModel.fromJson(Map<String, dynamic> json) {
    final data = (json['details'] is Map<String, dynamic>)
        ? json['details'] as Map<String, dynamic>
        : json;

    return HomeMusicPlaylistModel(
      id: _safeString(data['id']),
      title: _safeString(data['title'] ?? data['name'] ?? 'Unknown Playlist'),
      subtitle: _safeString(data['subtitle'] ?? data['description'] ?? ''),
      imageUrl: _sanitizeImageUrl(
        _safeString(data['image'] ?? data['pic'] ?? ''),
      ),
      url: _safeString(data['url'] ?? data['link'] ?? ''),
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

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'imageUrl': imageUrl,
      'url': url,
    };
  }

  HomeMusicPlaylistModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    String? imageUrl,
    String? url,
  }) {
    return HomeMusicPlaylistModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      imageUrl: imageUrl ?? this.imageUrl,
      url: url ?? this.url,
    );
  }

  bool get isValid => id.isNotEmpty && title.isNotEmpty;

  String get shortSubtitle {
    if (subtitle.isEmpty) return 'No description';
    return subtitle.length > 50 ? '${subtitle.substring(0, 50)}...' : subtitle;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is HomeMusicPlaylistModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
