import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:music_beats/core/network/export.dart';

class SignUpRequestModel {
  SignUpRequestModel({
    required this.name,
    required this.email,
    required this.password,
    this.uid,
    this.phone,
    this.imageUrl,
    this.bio,
    this.favoriteGenre,
    this.favoriteArtist,
    this.totalSongsLiked = 0,
    this.isPrivateProfile = false,
    this.createdAt,
    this.updatedAt,
  });

  ///! Create model from Firestore document
  factory SignUpRequestModel.fromJson(Map<String, dynamic> json) {
    // Helper to convert createdAt/updatedAt to Timestamp
    Timestamp? _parseTimestamp(dynamic value) {
      if (value == null) return null;
      if (value is Timestamp) return value;
      if (value is String) {
        try {
          final dateTime = DateTime.parse(value);
          return Timestamp.fromDate(dateTime);
        } on Failure catch (_) {
          return null;
        }
      }
      return null;
    }

    return SignUpRequestModel(
      uid: json['uid'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      password: json['password'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      bio: json['bio'] as String? ?? '',
      favoriteGenre: json['favoriteGenre'] as String? ?? '',
      favoriteArtist: json['favoriteArtist'] as String? ?? '',
      totalSongsLiked: json['totalSongsLiked'] as int? ?? 0,
      isPrivateProfile: json['isPrivateProfile'] as bool? ?? false,
      createdAt: _parseTimestamp(json['createdAt']),
      updatedAt: _parseTimestamp(json['updatedAt']),
    );
  }

  final String? uid;
  final String name;
  final String email;
  final String password;
  final String? phone;
  final String? imageUrl;
  final String? bio;
  final String? favoriteGenre;
  final String? favoriteArtist;
  final int totalSongsLiked;
  final bool isPrivateProfile;
  final Timestamp? createdAt;
  final Timestamp? updatedAt;

  // Convert to JSON for Firestore
  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'phone': phone ?? '',
      'imageUrl': imageUrl ?? '',
      'bio': bio ?? '',
      'favoriteGenre': favoriteGenre ?? '',
      'favoriteArtist': favoriteArtist ?? '',
      'totalSongsLiked': totalSongsLiked,
      'isPrivateProfile': isPrivateProfile,
      'createdAt': createdAt ?? Timestamp.now(),
      'updatedAt': Timestamp.now(),
    };
  }

  /// Create a copy with modified fields
  SignUpRequestModel copyWith({
    String? uid,
    String? name,
    String? email,
    String? password,
    String? phone,
    String? imageUrl,
    String? bio,
    String? favoriteGenre,
    String? favoriteArtist,
    int? totalSongsLiked,
    bool? isPrivateProfile,
    Timestamp? createdAt,
    Timestamp? updatedAt,
  }) {
    return SignUpRequestModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      phone: phone ?? this.phone,
      imageUrl: imageUrl ?? this.imageUrl,
      bio: bio ?? this.bio,
      favoriteGenre: favoriteGenre ?? this.favoriteGenre,
      favoriteArtist: favoriteArtist ?? this.favoriteArtist,
      totalSongsLiked: totalSongsLiked ?? this.totalSongsLiked,
      isPrivateProfile: isPrivateProfile ?? this.isPrivateProfile,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() =>
      'SignUpRequestModel(uid: $uid, name: $name, email: $email, phone: $phone, bio: $bio, favoriteGenre: $favoriteGenre, favoriteArtist: $favoriteArtist)';

  @override
  bool operator ==(covariant SignUpRequestModel other) {
    if (identical(this, other)) return true;

    return other.uid == uid &&
        other.name == name &&
        other.email == email &&
        other.phone == phone &&
        other.imageUrl == imageUrl &&
        other.bio == bio &&
        other.favoriteGenre == favoriteGenre &&
        other.favoriteArtist == favoriteArtist;
  }

  @override
  int get hashCode =>
      uid.hashCode ^
      name.hashCode ^
      email.hashCode ^
      phone.hashCode ^
      imageUrl.hashCode ^
      bio.hashCode ^
      favoriteGenre.hashCode ^
      favoriteArtist.hashCode;
}
