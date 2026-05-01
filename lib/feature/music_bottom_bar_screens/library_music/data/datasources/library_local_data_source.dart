import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/models/favorite_song_model.dart';

abstract class LibraryLocalDataSource {
  // ! Fetch all favorite songs from local storage
  List<FavoriteSongModel> getFavoriteSongs();
  // ! Add a song to favorites in local storage
  Future<void> addFavoriteSong(FavoriteSongModel model);
  // ! Remove a song from favorites in local storage by song ID
  Future<void> removeFavoriteSong(String songId);
  // ! Check if a song is already favorited by song ID
  bool isSongFavorited(String songId);

  int getFavoritesCount();

  Future<void> clearAllFavorites();
}
