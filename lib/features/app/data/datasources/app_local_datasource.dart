import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_info_model.dart';

abstract class AppLocalDataSource {
  Future<bool> isFirstLaunch();
  Future<void> setFirstLaunch(bool isFirst);
  Future<bool> hasCompletedOnboarding();
  Future<void> setOnboardingCompleted(bool completed);
  Future<AppInitializationDataModel> getInitializationData();
}

class AppLocalDataSourceImpl implements AppLocalDataSource {
  final SharedPreferences sharedPreferences;

  static const String isFirstLaunchKey = 'is_first_launch';
  static const String onboardingCompletedKey = 'onboarding_completed';

  AppLocalDataSourceImpl(this.sharedPreferences);

  @override
  Future<bool> isFirstLaunch() async {
    return sharedPreferences.getBool(isFirstLaunchKey) ?? true;
  }

  @override
  Future<void> setFirstLaunch(bool isFirst) async {
    await sharedPreferences.setBool(isFirstLaunchKey, isFirst);
  }

  @override
  Future<bool> hasCompletedOnboarding() async {
    return sharedPreferences.getBool(onboardingCompletedKey) ?? false;
  }

  @override
  Future<void> setOnboardingCompleted(bool completed) async {
    await sharedPreferences.setBool(onboardingCompletedKey, completed);
  }

  @override
  Future<AppInitializationDataModel> getInitializationData() async {
    final isFirstLaunch = await this.isFirstLaunch();
    final hasCompletedOnboarding = await this.hasCompletedOnboarding();

    // في التطبيق الحقيقي، يجب التحقق من حالة المستخدم من AuthRepository
    final isUserLoggedIn = sharedPreferences.getBool('is_logged_in') ?? false;
    final userId = sharedPreferences.getString('user_id');

    return AppInitializationDataModel(
      isFirstLaunch: isFirstLaunch,
      hasCompletedOnboarding: hasCompletedOnboarding,
      isUserLoggedIn: isUserLoggedIn,
      userId: userId,
    );
  }
}