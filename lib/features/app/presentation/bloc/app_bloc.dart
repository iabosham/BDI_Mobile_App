import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_info.dart';
import '../../domain/usecases/get_app_info.dart';
import '../../domain/usecases/initialize_app.dart';
import 'app_event.dart';
import 'app_state.dart';

class AppBloc extends Bloc<AppEvent, AppState> {
  final GetAppInfo getAppInfo;
  final InitializeApp initializeApp;

  AppBloc({
    required this.getAppInfo,
    required this.initializeApp,
  }) : super(const AppInitial()) {
    on<AppInitialized>(_onAppInitialized);
    on<AppInfoRequested>(_onAppInfoRequested);
    on<AppOnboardingCompleted>(_onAppOnboardingCompleted);
    on<AppFirstLaunchCompleted>(_onAppFirstLaunchCompleted);
  }

  Future<void> _onAppInitialized(
    AppInitialized event,
    Emitter<AppState> emit,
  ) async {
    emit(const AppLoading());

    // تهيئة التطبيق
    final initResult = await initializeApp.call();

    initResult.fold(
      (failure) => emit(AppError(failure: failure)),
      (initData) async {
        emit(AppInitialized(initData: initData));

        // محاولة الحصول على معلومات التطبيق
        final appInfoResult = await getAppInfo.call();

        appInfoResult.fold(
          (failure) {
            // في حالة فشل الحصول على معلومات التطبيق، نتابع بدونها
            emit(AppReady(initData: initData));
          },
          (appInfo) {
            if (appInfo.isMaintenanceMode) {
              emit(AppMaintenanceMode(
                message: appInfo.maintenanceMessage ?? 'التطبيق في وضع الصيانة',
              ));
            } else if (appInfo.needsUpdate) {
              emit(AppUpdateRequired(
                message: appInfo.updateMessage ?? 'يجب تحديث التطبيق',
                isForced: appInfo.forceUpdate,
              ));
            } else {
              emit(AppReady(
                appInfo: appInfo,
                initData: initData,
              ));
            }
          },
        );
      },
    );
  }

  Future<void> _onAppInfoRequested(
    AppInfoRequested event,
    Emitter<AppState> emit,
  ) async {
    if (state is AppReady) {
      final currentState = state as AppReady;

      final result = await getAppInfo.call();

      result.fold(
        (failure) => emit(AppError(failure: failure)),
        (appInfo) {
          if (appInfo.isMaintenanceMode) {
            emit(AppMaintenanceMode(
              message: appInfo.maintenanceMessage ?? 'التطبيق في وضع الصيانة',
            ));
          } else if (appInfo.needsUpdate) {
            emit(AppUpdateRequired(
              message: appInfo.updateMessage ?? 'يجب تحديث التطبيق',
              isForced: appInfo.forceUpdate,
            ));
          } else {
            emit(AppReady(
              appInfo: appInfo,
              initData: currentState.initData,
            ));
          }
        },
      );
    }
  }

  Future<void> _onAppOnboardingCompleted(
    AppOnboardingCompleted event,
    Emitter<AppState> emit,
  ) async {
    if (state is AppReady) {
      final currentState = state as AppReady;

      // في التطبيق الحقيقي، يجب حفظ هذه المعلومة
      // await setOnboardingCompleted.call(true);

      final updatedInitData = AppInitializationData(
        isFirstLaunch: currentState.initData.isFirstLaunch,
        hasCompletedOnboarding: true,
        isUserLoggedIn: currentState.initData.isUserLoggedIn,
        userId: currentState.initData.userId,
      );

      emit(AppReady(
        appInfo: currentState.appInfo,
        initData: updatedInitData,
      ));
    }
  }

  Future<void> _onAppFirstLaunchCompleted(
    AppFirstLaunchCompleted event,
    Emitter<AppState> emit,
  ) async {
    if (state is AppReady) {
      final currentState = state as AppReady;

      // في التطبيق الحقيقي، يجب حفظ هذه المعلومة
      // await markFirstLaunchComplete.call();

      final updatedInitData = AppInitializationData(
        isFirstLaunch: false,
        hasCompletedOnboarding: currentState.initData.hasCompletedOnboarding,
        isUserLoggedIn: currentState.initData.isUserLoggedIn,
        userId: currentState.initData.userId,
      );

      emit(AppReady(
        appInfo: currentState.appInfo,
        initData: updatedInitData,
      ));
    }
  }
}