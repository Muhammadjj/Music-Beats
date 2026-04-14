import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/playlist_model.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

/// Combined Home State - Manages all home screen data
class HomeState {
  final bool isLoadingPlaylists;
  final bool isLoadingTopCharts;
  final bool isLoadingDailyTrending;

  final List<PlaylistModel>? playlists;
  final List<TrackModel>? topCharts;
  final List<TrackModel>? dailyTrending;

  final String? playlistsError;
  final String? topChartsError;
  final String? dailyTrendingError;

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

  /// Initial state
  static const HomeState initial = HomeState();

  /// Copy with method for immutable updates
  HomeState copyWith({
    bool? isLoadingPlaylists,
    bool? isLoadingTopCharts,
    bool? isLoadingDailyTrending,
    List<PlaylistModel>? playlists,
    List<TrackModel>? topCharts,
    List<TrackModel>? dailyTrending,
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
