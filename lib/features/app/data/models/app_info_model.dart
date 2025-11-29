import '../../domain/entities/app_info.dart';

class AppInfoModel extends AppInfo {
  const AppInfoModel({
    required super.version,
    required super.buildNumber,
    required super.isMaintenanceMode,
    required super.forceUpdate,
    super.updateMessage,
    super.maintenanceMessage,
    required super.supportedVersions,
  });

  factory AppInfoModel.fromJson(Map<String, dynamic> json) {
    return AppInfoModel(
      version: json['version'],
      buildNumber: json['build_number'],
      isMaintenanceMode: json['is_maintenance_mode'] ?? false,
      forceUpdate: json['force_update'] ?? false,
      updateMessage: json['update_message'],
      maintenanceMessage: json['maintenance_message'],
      supportedVersions: List<String>.from(json['supported_versions'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'version': version,
      'build_number': buildNumber,
      'is_maintenance_mode': isMaintenanceMode,
      'force_update': forceUpdate,
      'update_message': updateMessage,
      'maintenance_message': maintenanceMessage,
      'supported_versions': supportedVersions,
    };
  }
}

class AppInitializationDataModel extends AppInitializationData {
  const AppInitializationDataModel({
    required super.isFirstLaunch,
    required super.hasCompletedOnboarding,
    required super.isUserLoggedIn,
    super.userId,
  });

  factory AppInitializationDataModel.fromJson(Map<String, dynamic> json) {
    return AppInitializationDataModel(
      isFirstLaunch: json['is_first_launch'] ?? true,
      hasCompletedOnboarding: json['has_completed_onboarding'] ?? false,
      isUserLoggedIn: json['is_user_logged_in'] ?? false,
      userId: json['user_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'is_first_launch': isFirstLaunch,
      'has_completed_onboarding': hasCompletedOnboarding,
      'is_user_logged_in': isUserLoggedIn,
      'user_id': userId,
    };
  }
}