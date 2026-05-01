import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/datasources/library_local_data_source_impl.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/data/repositories/library_repository_impl.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/repositories/library_repository.dart';
import 'package:music_beats/feature/music_bottom_bar_screens/library_music/domain/usecases/library_usecases.dart';

/// ============================================================================
/// DATA SOURCE PROVIDERS
/// ============================================================================

/// Singleton instance of local data source
/// Initialize this in main.dart with await libraryLocalDataSourceProvider.init()
final libraryLocalDataSourceProvider = Provider<LibraryLocalDataSourceImpl>((
  ref,
) {
  return LibraryLocalDataSourceImpl();
});

/// ============================================================================
/// REPOSITORY PROVIDERS
/// ============================================================================

/// Repository provider - provides clean architecture interface
final libraryRepositoryProvider = Provider<LibraryRepository>((ref) {
  final dataSource = ref.watch(libraryLocalDataSourceProvider);
  return LibraryRepositoryImpl(localDataSource: dataSource);
});

/// ============================================================================
/// USE CASE PROVIDERS
/// ============================================================================

/// Get all favorites usecase
final Provider<GetFavoritesUseCase> getFavoritesUseCaseProvider = Provider((
  ref,
) {
  final repository = ref.watch(libraryRepositoryProvider);
  return GetFavoritesUseCase(repository: repository);
});

/// Add favorite usecase
final Provider<AddFavoriteUseCase> addFavoriteUseCaseProvider = Provider((ref) {
  final repository = ref.watch(libraryRepositoryProvider);
  return AddFavoriteUseCase(repository: repository);
});

/// Remove favorite usecase
final Provider<RemoveFavoriteUseCase> removeFavoriteUseCaseProvider = Provider((
  ref,
) {
  final repository = ref.watch(libraryRepositoryProvider);
  return RemoveFavoriteUseCase(repository: repository);
});

/// Check if favorited usecase
final Provider<IsSongFavoritedUseCase> isSongFavoritedUseCaseProvider =
    Provider((ref) {
      final repository = ref.watch(libraryRepositoryProvider);
      return IsSongFavoritedUseCase(repository: repository);
    });

/// Clear favorites usecase
final Provider<ClearFavoritesUseCase> clearFavoritesUseCaseProvider = Provider((
  ref,
) {
  final repository = ref.watch(libraryRepositoryProvider);
  return ClearFavoritesUseCase(repository: repository);
});
