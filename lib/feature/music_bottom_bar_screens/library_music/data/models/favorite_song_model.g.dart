// GENERATED CODE - MANUAL FALLBACK FOR HIVE CE
// This file matches what build_runner would generate for FavoriteSongModel.

part of 'favorite_song_model.dart';

class FavoriteSongModelAdapter extends TypeAdapter<FavoriteSongModel> {
  @override
  final int typeId = 1;

  @override
  FavoriteSongModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{};
    for (var i = 0; i < numOfFields; i++) {
      fields[reader.readByte()] = reader.read();
    }
    return FavoriteSongModel(
      songId: fields[0] as String,
      songTitle: fields[1] as String,
      artistName: fields[2] as String,
      imageUrl: fields[3] as String?,
      addedDate: fields[4] as DateTime,
      duration: fields[5] as int,
      songUrl: fields[6] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, FavoriteSongModel obj) {
    writer
      ..writeByte(6)
      ..writeByte(0)
      ..write(obj.songId)
      ..writeByte(1)
      ..write(obj.songTitle)
      ..writeByte(2)
      ..write(obj.artistName)
      ..writeByte(3)
      ..write(obj.imageUrl)
      ..writeByte(4)
      ..write(obj.addedDate)
      ..writeByte(5)
      ..write(obj.duration);
    if (obj.songUrl != null) {
      writer
        ..writeByte(6)
        ..write(obj.songUrl);
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FavoriteSongModelAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
