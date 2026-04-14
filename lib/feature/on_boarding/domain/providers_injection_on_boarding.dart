import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/feature/on_boarding/data/local_source/on_boarding_local_source.dart';
import 'package:music_beats/feature/on_boarding/data/repository/on_boarding_repository_impl.dart';
import 'package:music_beats/feature/on_boarding/domain/repo/on_boarding_repository.dart';
import 'package:music_beats/feature/on_boarding/domain/usecases/on_boarding_usecases.dart';

// ! Clean Architecture Providers (Dependency Injection)
// ============================================================================

///! Local Data Source Provider
final onBoardingLocalSourceProvider = Provider<OnBoardingLocalSource>(
  (ref) => OnBoardingLocalSourceImpl(),
);

///! Repository Provider
final onBoardingRepositoryProvider = Provider<OnBoardingRepository>(
  (ref) => OnBoardingRepositoryImpl(
    ref.watch(onBoardingLocalSourceProvider),
  ),
);

///! Use Cases Providers
final Provider<CheckOnBoardingStatusUseCase>
checkOnBoardingStatusUseCaseProvider = Provider(
  (ref) => CheckOnBoardingStatusUseCase(
    ref.watch(onBoardingRepositoryProvider),
  ),
);

final Provider<GetOnBoardingPagesUseCase> getOnBoardingPagesUseCaseProvider =
    Provider(
      (ref) => GetOnBoardingPagesUseCase(
        ref.watch(onBoardingRepositoryProvider),
      ),
    );

final Provider<CompleteOnBoardingUseCase> completeOnBoardingUseCaseProvider =
    Provider(
      (ref) => CompleteOnBoardingUseCase(
        ref.watch(onBoardingRepositoryProvider),
      ),
    );
