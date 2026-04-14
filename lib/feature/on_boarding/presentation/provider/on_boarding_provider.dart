import 'dart:developer';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:music_beats/core/network/export.dart';
import 'package:music_beats/feature/on_boarding/domain/entities/model/on_boarding_entity.dart';
import 'package:music_beats/feature/on_boarding/domain/providers_injection_on_boarding.dart';
import 'package:music_beats/feature/on_boarding/domain/usecases/on_boarding_usecases.dart';

// ! State

class OnBoardingState {
  const OnBoardingState({
    this.isCompleted = false,
    this.pages = const [],
    this.isLoading = false,
  });

  final bool isCompleted;
  final List<OnBoardingEntity> pages;
  final bool isLoading;

  OnBoardingState copyWith({
    bool? isCompleted,
    List<OnBoardingEntity>? pages,
    bool? isLoading,
  }) {
    return OnBoardingState(
      isCompleted: isCompleted ?? this.isCompleted,
      pages: pages ?? this.pages,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

// ! Notifier
class OnBoardingNotifier extends Notifier<OnBoardingState> {
  late CheckOnBoardingStatusUseCase _checkStatusUseCase;
  late GetOnBoardingPagesUseCase _getPagesUseCase;
  late CompleteOnBoardingUseCase _completeUseCase;

  @override
  OnBoardingState build() {
    _checkStatusUseCase = ref.watch(checkOnBoardingStatusUseCaseProvider);
    _getPagesUseCase = ref.watch(getOnBoardingPagesUseCaseProvider);
    _completeUseCase = ref.watch(completeOnBoardingUseCaseProvider);

    Future.microtask(_initialize);
    return const OnBoardingState(isLoading: true, pages: []);
  }

  Future<void> _initialize() async {
    try {
      final isCompleted = await _checkStatusUseCase();
      final pages = await _getPagesUseCase();

      state = state.copyWith(
        isCompleted: isCompleted,
        pages: pages,
        isLoading: false,
      );
    } on Failure catch (e) {
      log('Error initializing onboarding: $e');
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> completeOnBoarding() async {
    try {
      await _completeUseCase();
      state = state.copyWith(isCompleted: true);
    } on Failure catch (e) {
      log('Error completing onboarding: $e');
      state = state.copyWith(isCompleted: false);
    }
  }
}

// ! Main Provider

final onBoardingNotifierProvider =
    NotifierProvider<OnBoardingNotifier, OnBoardingState>(
      OnBoardingNotifier.new,
    );
