import 'package:equatable/equatable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/app_info.dart';

abstract class AppState extends Equatable {
  const AppState();

  @override
  List<Object?> get props => [];
}

class AppInitial extends AppState {
  const AppInitial();
}

class AppLoading extends AppState {
  const AppLoading();
}

class AppInitialized extends AppState {
  final AppInitializationData initData;

  const AppInitialized({required this.initData});

  @override
  List<Object?> get props => [initData];
}

class AppReady extends AppState {
  final AppInfo? appInfo;
  final AppInitializationData initData;

  const AppReady({
    this.appInfo,
    required this.initData,
  });

  @override
  List<Object?> get props => [appInfo, initData];
}

class AppMaintenanceMode extends AppState {
  final String message;

  const AppMaintenanceMode({required this.message});

  @override
  List<Object?> get props => [message];
}

class AppUpdateRequired extends AppState {
  final String message;
  final bool isForced;

  const AppUpdateRequired({
    required this.message,
    required this.isForced,
  });

  @override
  List<Object?> get props => [message, isForced];
}

class AppError extends AppState {
  final Failure failure;

  const AppError({required this.failure});

  @override
  List<Object?> get props => [failure];
}