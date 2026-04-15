import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/playlist_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

class HomeState {
  const HomeState({
    this.isLoadingPlaylists = false,
    this.isLoadingTopCharts = false,
    this.isLoadingDailyTrending = false,
    this.playlists,
    this.topCharts,
    this.dailyTrending,
    this.playlistsError,
    this.topChartsError,
    this.dailyTrendingError,
  });
  final bool isLoadingPlaylists;
  final bool isLoadingTopCharts;
  final bool isLoadingDailyTrending;

  final List<HomeMusicPlaylistModel>? playlists;
  final List<HomeMusicTrackModel>? topCharts;
  final List<HomeMusicTrackModel>? dailyTrending;

  final String? playlistsError;
  final String? topChartsError;
  final String? dailyTrendingError;

  /// Initial state
  static const HomeState initial = HomeState();

  /// Copy with method for immutable updates
  HomeState copyWith({
    bool? isLoadingPlaylists,
    bool? isLoadingTopCharts,
    bool? isLoadingDailyTrending,
    List<HomeMusicPlaylistModel>? playlists,
    List<HomeMusicTrackModel>? topCharts,
    List<HomeMusicTrackModel>? dailyTrending,
    String? playlistsError,
    String? topChartsError,
    String? dailyTrendingError,
  }) {
    return HomeState(
      isLoadingPlaylists: isLoadingPlaylists ?? this.isLoadingPlaylists,
      isLoadingTopCharts: isLoadingTopCharts ?? this.isLoadingTopCharts,
      isLoadingDailyTrending:
          isLoadingDailyTrending ?? this.isLoadingDailyTrending,
      playlists: playlists ?? this.playlists,
      topCharts: topCharts ?? this.topCharts,
      dailyTrending: dailyTrending ?? this.dailyTrending,
      playlistsError: playlistsError ?? this.playlistsError,
      topChartsError: topChartsError ?? this.topChartsError,
      dailyTrendingError: dailyTrendingError ?? this.dailyTrendingError,
    );
  }

  @override
  String toString() {
    return 'HomeState('
        'playlists: ${playlists?.length}, '
        'topCharts: ${topCharts?.length}, '
        'dailyTrending: ${dailyTrending?.length}, '
        'loading: [$isLoadingPlaylists, $isLoadingTopCharts, $isLoadingDailyTrending])';
  }
}
