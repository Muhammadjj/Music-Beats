import 'package:jiosaavn/jiosaavn.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/data/models/track_model.dart';

class HomeState {
  const HomeState({
    this.isLoadingTopCharts = false,
    this.isLoadingDailyTrending = false,
    this.topCharts,
    this.dailyTrending,
    this.topChartsError,
    this.dailyTrendingError,
  });
  final bool isLoadingTopCharts;
  final bool isLoadingDailyTrending;

  final List<AlbumResponse>? topCharts;
  final List<HomeMusicTrackModel>? dailyTrending;

  final String? topChartsError;
  final String? dailyTrendingError;

  /// Initial state
  static const HomeState initial = HomeState();

  /// Copy with method for immutable updates
  HomeState copyWith({
    bool? isLoadingTopCharts,
    bool? isLoadingDailyTrending,
    List<AlbumResponse>? topCharts,
    List<HomeMusicTrackModel>? dailyTrending,
    String? topChartsError,
    String? dailyTrendingError,
  }) {
    return HomeState(
      isLoadingTopCharts: isLoadingTopCharts ?? this.isLoadingTopCharts,
      isLoadingDailyTrending:
          isLoadingDailyTrending ?? this.isLoadingDailyTrending,
      topCharts: topCharts ?? this.topCharts,
      dailyTrending: dailyTrending ?? this.dailyTrending,
      topChartsError: topChartsError ?? this.topChartsError,
      dailyTrendingError: dailyTrendingError ?? this.dailyTrendingError,
    );
  }

  @override
  String toString() {
    return 'HomeState('
        'topCharts: ${topCharts?.length}, '
        'dailyTrending: ${dailyTrending?.length}, '
        'loading: [$isLoadingTopCharts, $isLoadingDailyTrending])';
  }
}
