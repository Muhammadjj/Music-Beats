import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/on_boarding/domain/entities/model/on_boarding_entity.dart';

/// OnBoarding Repository Interface
abstract class OnBoardingRepository {
  //* Get all on-boarding pages
  ResultFuture<List<OnBoardingEntity>> getOnBoardingPages();

  //* Check if on-boarding is completed
  ResultFuture<bool> isOnBoardingCompleted();

  //*  Mark on-boarding as completed
  ResultFuture<void> completeOnBoarding();

  //* Reset on-boarding (for testing)
  ResultFuture<void> resetOnBoarding();
}
