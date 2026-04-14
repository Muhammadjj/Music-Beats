import 'package:flutter_riverpod/legacy.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/usecases/get_daily_trending_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/usecases/get_top_charts_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/domain/usecases/get_trending_playlists_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home_music/presentation/states/home_state.dart';

/// Single unified notifier for managing all home screen data
class HomeNotifier extends StateNotifier<HomeState> {
  HomeNotifier(
    this._getTrendingPlaylistsUseCase,
    this._getTopChartsUseCase,
    this._getDailyTrendingUseCase,
  ) : super(HomeState.initial);
  final GetTrendingPlaylistsUseCase _getTrendingPlaylistsUseCase;
  final GetTopChartsUseCase _getTopChartsUseCase;
  final GetDailyTrendingUseCase _getDailyTrendingUseCase;

  /// Fetch trending playlists
  Future<void> fetchTrendingPlaylists() async {
    state = state.copyWith(isLoadingPlaylists: true);

    final result = await _getTrendingPlaylistsUseCase();

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoadingPlaylists: false,
          playlistsError: failure.message,
        );
      },
      (playlists) {
        state = state.copyWith(
          isLoadingPlaylists: false,
          playlists: playlists,
        );
      },
    );
  }

  /// Fetch top charts
  Future<void> fetchTopCharts({int limit = 200}) async {
    state = state.copyWith(isLoadingTopCharts: true);

    final result = await _getTopChartsUseCase(GetTopChartsParams(limit: limit));

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoadingTopCharts: false,
          topChartsError: failure.message,
        );
      },
      (tracks) {
        state = state.copyWith(
          isLoadingTopCharts: false,
          topCharts: tracks,
        );
      },
    );
  }

  /// Fetch daily trending
  Future<void> fetchDailyTrending() async {
    state = state.copyWith(
      isLoadingDailyTrending: true,
    );

    final result = await _getDailyTrendingUseCase();

    result.fold(
      (failure) {
        state = state.copyWith(
          isLoadingDailyTrending: false,
          dailyTrendingError: failure.message,
        );
      },
      (tracks) {
        state = state.copyWith(
          isLoadingDailyTrending: false,
          dailyTrending: tracks,
        );
      },
    );
  }

  /// Fetch all data simultaneously
  Future<void> fetchAllData() async {
    await Future.wait([
      fetchTrendingPlaylists(),
      fetchTopCharts(),
      fetchDailyTrending(),
    ]);
  }

  /// Clear all state
  void clearState() {
    state = HomeState.initial;
  }

  /// Reset specific errors
  void clearPlaylistsError() {
    state = state.copyWith();
  }

  void clearTopChartsError() {
    state = state.copyWith();
  }

  void clearDailyTrendingError() {
    state = state.copyWith();
  }
}
