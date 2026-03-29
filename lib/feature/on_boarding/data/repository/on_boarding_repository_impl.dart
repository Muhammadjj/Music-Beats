import 'package:dartz/dartz.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/core/utils/type_def.dart';
import 'package:music_beats/feature/on_boarding/data/local_source/on_boarding_local_source.dart';
import 'package:music_beats/feature/on_boarding/domain/entities/model/on_boarding_entity.dart';
import 'package:music_beats/feature/on_boarding/domain/repo/on_boarding_repository.dart';

/// Implementation of OnBoardingRepository
class OnBoardingRepositoryImpl implements OnBoardingRepository {
  OnBoardingRepositoryImpl(this.localSource);
  final OnBoardingLocalSource localSource;

  @override
  ResultFuture<List<OnBoardingEntity>> getOnBoardingPages() async {
    try {
      final result = OnBoardingEntity.samplePages;
      return Right(result);
    } on Failure catch (error) {
      return Left(ErrorHandler.handle(error).failure!);
    }
  }

  @override
  ResultFuture<bool> isOnBoardingCompleted() async {
    try {
      final result = await localSource.isOnBoardingCompleted();
      return Right(result);
    } on Failure catch (error) {
      return Left(ErrorHandler.handle(error).failure!);
    }
  }

  @override
  ResultFuture<void> completeOnBoarding() async {
    try {
      await localSource.completeOnBoarding();
      return const Right(null);
    } on Failure catch (error) {
      return Left(ErrorHandler.handle(error).failure!);
    }
  }

  @override
  ResultFuture<void> resetOnBoarding() async {
    try {
      await localSource.resetOnBoarding();
      return const Right(null);
    } on Failure catch (error) {
      return Left(ErrorHandler.handle(error).failure!);
    }
  }
}
