import 'package:equatable/equatable.dart';

abstract class AppEvent extends Equatable {
  const AppEvent();

  @override
  List<Object?> get props => [];
}

class AppInitialized extends AppEvent {
  const AppInitialized();
}

class AppInfoRequested extends AppEvent {
  const AppInfoRequested();
}

class AppOnboardingCompleted extends AppEvent {
  const AppOnboardingCompleted();
}

class AppFirstLaunchCompleted extends AppEvent {
  const AppFirstLaunchCompleted();
}