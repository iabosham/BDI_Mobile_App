import 'package:equatable/equatable.dart';

class AppInfo extends Equatable {
  final String version;
  final String buildNumber;
  final bool isMaintenanceMode;
  final bool forceUpdate;
  final String? updateMessage;
  final String? maintenanceMessage;
  final List<String> supportedVersions;

  const AppInfo({
    required this.version,
    required this.buildNumber,
    required this.isMaintenanceMode,
    required this.forceUpdate,
    this.updateMessage,
    this.maintenanceMessage,
    required this.supportedVersions,
  });

  bool get needsUpdate => !supportedVersions.contains(version);

  @override
  List<Object?> get props => [
        version,
        buildNumber,
        isMaintenanceMode,
        forceUpdate,
        updateMessage,
        maintenanceMessage,
        supportedVersions,
      ];
}

class AppInitializationData extends Equatable {
  final bool isFirstLaunch;
  final bool hasCompletedOnboarding;
  final bool isUserLoggedIn;
  final String? userId;

  const AppInitializationData({
    required this.isFirstLaunch,
    required this.hasCompletedOnboarding,
    required this.isUserLoggedIn,
    this.userId,
  });

  @override
  List<Object?> get props => [
        isFirstLaunch,
        hasCompletedOnboarding,
        isUserLoggedIn,
        userId,
      ];
}