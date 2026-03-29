import 'dart:developer';

import 'package:music_beats/core/local_storage/app_shared_preferences.dart';
import 'package:music_beats/core/network/export.dart';

///! Local Data Source for OnBoarding
abstract class OnBoardingLocalSource {
  Future<bool> isOnBoardingCompleted();
  Future<void> completeOnBoarding();
  Future<void> resetOnBoarding();
}

///! Implementation of OnBoardingLocalSource
class OnBoardingLocalSourceImpl implements OnBoardingLocalSource {
  // * is on-boarding completed?
  @override
  Future<bool> isOnBoardingCompleted() async {
    try {
      log('Check Status : ${AppSharedPreferences.onBoardingCompletedKey}');
      return AppSharedPreferences.isOnBoardingCompleted();
    } catch (error) {
      log('Error occurred while checking on-boarding status: $error');
      throw ErrorHandler.handle(error).failure!;
    }
  }

  // * Complete on-boarding
  @override
  Future<void> completeOnBoarding() async {
    try {
      log(
        'Completing on-boarding: ${AppSharedPreferences.onBoardingCompletedKey}}',
      );
      return AppSharedPreferences.setOnBoardingCompleted();
    } catch (error) {
      log('Error occurred while completing on-boarding: $error');
      throw ErrorHandler.handle(error).failure!;
    }
  }

  //  * Reset on-boarding (for testing)
  @override
  Future<void> resetOnBoarding() async {
    try {
      log(
        'Resetting on-boarding status: ${AppSharedPreferences.onBoardingCompletedKey}',
      );
      return AppSharedPreferences.resetOnBoarding();
    } catch (error) {
      log('Error occurred while resetting on-boarding: $error');
      throw ErrorHandler.handle(error).failure!;
    }
  }
}
