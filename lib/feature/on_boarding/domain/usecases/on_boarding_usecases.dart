import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/on_boarding/domain/entities/model/on_boarding_entity.dart';
import 'package:music_beats/feature/on_boarding/domain/repo/on_boarding_repository.dart';

class CheckOnBoardingStatusUseCase {
  CheckOnBoardingStatusUseCase(this.repository);
  final OnBoardingRepository repository;

  Future<bool> call() async {
    final result = await repository.isOnBoardingCompleted();
    return result.fold(
      (failure) => throw ErrorHandler.handle(failure.message).failure!,
      (success) => success,
    );
  }
}

//! Get OnBoarding Pages Use Case
class GetOnBoardingPagesUseCase {
  GetOnBoardingPagesUseCase(this.repository);
  final OnBoardingRepository repository;

  Future<List<OnBoardingEntity>> call() async {
    final result = await repository.getOnBoardingPages();
    return result.fold(
      (failure) => throw ErrorHandler.handle(failure.message).failure!,
      (success) => success,
    );
  }
}

//! Complete OnBoarding Use Case
class CompleteOnBoardingUseCase {
  CompleteOnBoardingUseCase(this.repository);
  final OnBoardingRepository repository;

  Future<void> call() async {
    final result = await repository.completeOnBoarding();
    return result.fold(
      (failure) => throw ErrorHandler.handle(failure.message).failure!,
      (success) => success,
    );
  }
}

//! Reset OnBoarding Use Case
// class ResetOnBoardingUseCase {
//   ResetOnBoardingUseCase(this.repository);
//   final OnBoardingRepository repository;

//   Future<void> call() async {
//     final result = await repository.resetOnBoarding();
//     return result.fold(
//       (failure) => throw ErrorHandler.handle(failure.message).failure!,
//       (success) => success,
//     );
//   }
// }
