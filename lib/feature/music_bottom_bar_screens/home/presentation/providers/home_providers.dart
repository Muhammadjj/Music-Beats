import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/data/datasources/jiosaavn_remote_data_source.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/data/repositories/home_repository_impl.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/domain/usecases/get_daily_trending_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/domain/usecases/get_top_charts_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/domain/usecases/get_trending_playlists_usecase.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/presentation/notifiers/home_notifier.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/home/presentation/states/home_state.dart';

// =========== Data Source & Repository ===========
/// Use ApiService from core/network instead of Dio directly
final jioSaavnRemoteDataSourceProvider = Provider<JioSaavnRemoteDataSource>((
  ref,
) {
  final apiService = ref.watch(apiServiceProvider);
  return JioSaavnRemoteDataSourceImpl();
});

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  final remoteDataSource = ref.watch(jioSaavnRemoteDataSourceProvider);
  return HomeRepositoryImpl(remoteDataSource: remoteDataSource);
});

// =========== Use Cases ===========
final getTrendingPlaylistsUseCaseProvider =
    Provider<GetTrendingPlaylistsUseCase>((ref) {
      final repository = ref.watch(homeRepositoryProvider);
      return GetTrendingPlaylistsUseCase(repository: repository);
    });

final getTopChartsUseCaseProvider = Provider<GetTopChartsUseCase>((ref) {
  final repository = ref.watch(homeRepositoryProvider);
  return GetTopChartsUseCase(repository: repository);
});

final getDailyTrendingUseCaseProvider = Provider<GetDailyTrendingUseCase>((
  ref,
) {
  final repository = ref.watch(homeRepositoryProvider);
  return GetDailyTrendingUseCase(repository: repository);
});

// =========== Single Unified Home Notifier ===========
/// Combined state notifier for managing all home screen data
/// Handles trending playlists, top charts, and daily trending
final homeNotifierProvider = StateNotifierProvider<HomeNotifier, HomeState>((
  ref,
) {
  final trendingPlaylistsUseCase = ref.watch(
    getTrendingPlaylistsUseCaseProvider,
  );
  final topChartsUseCase = ref.watch(getTopChartsUseCaseProvider);
  final dailyTrendingUseCase = ref.watch(getDailyTrendingUseCaseProvider);

  return HomeNotifier(
    trendingPlaylistsUseCase,
    topChartsUseCase,
    dailyTrendingUseCase,
  );
});
