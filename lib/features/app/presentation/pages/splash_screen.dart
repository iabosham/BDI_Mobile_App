import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../bloc/app_bloc.dart';
import '../../widgets/animated_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _logoController;
  late AnimationController _fadeController;
  late Animation<double> _logoAnimation;
  late Animation<double> _fadeAnimation;

  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startSplashSequence();
  }

  void _initializeAnimations() {
    // Logo animation controller
    _logoController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    // Fade animation controller
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // Logo scale animation
    _logoAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoController,
      curve: Curves.elasticOut,
    ));

    // Fade in animation
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
  }

  void _startSplashSequence() {
    // Start fade animation immediately
    _fadeController.forward();

    // Start logo animation after short delay
    Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        _logoController.forward();
      }
    });

    // Navigate after splash duration
    _navigationTimer = Timer(const Duration(milliseconds: 3000), () {
      if (mounted) {
        _navigateToNext();
      }
    });
  }

  void _navigateToNext() {
    final appState = context.read<AppBloc>().state;

    if (appState is AppReady) {
      final initData = appState.initData;

      if (initData.isFirstLaunch || !initData.hasCompletedOnboarding) {
        context.go(Routes.onboarding);
      } else if (initData.isUserLoggedIn) {
        context.go(Routes.home);
      } else {
        context.go(Routes.login);
      }
    } else if (appState is AppMaintenanceMode) {
      // Stay on splash with maintenance message
    } else if (appState is AppUpdateRequired) {
      // Stay on splash with update message
    }
  }

  @override
  void dispose() {
    _logoController.dispose();
    _fadeController.dispose();
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: BlocListener<AppBloc, AppState>(
          listener: (context, state) {
            if (state is AppReady ||
                state is AppMaintenanceMode ||
                state is AppUpdateRequired) {
              // Cancel timer and navigate immediately if state changes
              _navigationTimer?.cancel();
              Future.delayed(const Duration(milliseconds: 500), () {
                if (mounted) _navigateToNext();
              });
            }
          },
          child: SafeArea(
            child: AnimatedBuilder(
              animation: _fadeAnimation,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimation.value,
                  child: Column(
                    children: [
                      // Main content
                      Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Animated Logo
                              AnimatedBuilder(
                                animation: _logoAnimation,
                                builder: (context, child) {
                                  return Transform.scale(
                                    scale: _logoAnimation.value,
                                    child: const AnimatedLogo(
                                      size: 120,
                                    ),
                                  );
                                },
                              ),

                              const SizedBox(height: 32),

                              // App Title
                              Text(
                                'معهد تطوير الأعمال',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primary,
                                  letterSpacing: 0.5,
                                ),
                                textAlign: TextAlign.center,
                              ),

                              const SizedBox(height: 8),

                              // Subtitle
                              Text(
                                'Business Development Institute',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.secondary,
                                  letterSpacing: 0.3,
                                ),
                                textAlign: TextAlign.center,
                              ),

                              const SizedBox(height: 48),

                              // Loading indicator or status message
                              BlocBuilder<AppBloc, AppState>(
                                builder: (context, state) {
                                  if (state is AppLoading) {
                                    return Column(
                                      children: [
                                        SizedBox(
                                          width: 32,
                                          height: 32,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 3,
                                            valueColor: AlwaysStoppedAnimation<Color>(
                                              AppColors.primary,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          'جاري التحميل...',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: AppColors.secondary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    );
                                  }

                                  if (state is AppMaintenanceMode) {
                                    return Column(
                                      children: [
                                        Icon(
                                          Icons.build_rounded,
                                          size: 32,
                                          color: AppColors.warning,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          state.message,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: AppColors.warning,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                      ],
                                    );
                                  }

                                  if (state is AppUpdateRequired) {
                                    return Column(
                                      children: [
                                        Icon(
                                          Icons.system_update_rounded,
                                          size: 32,
                                          color: AppColors.primary,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          state.message,
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: AppColors.primary,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        if (!state.isForced) ...[
                                          const SizedBox(height: 16),
                                          TextButton(
                                            onPressed: _navigateToNext,
                                            style: TextButton.styleFrom(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 24,
                                                vertical: 12,
                                              ),
                                            ),
                                            child: Text(
                                              'متابعة بدون تحديث',
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: AppColors.secondary,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ],
                                    );
                                  }

                                  if (state is AppError) {
                                    return Column(
                                      children: [
                                        Icon(
                                          Icons.error_outline_rounded,
                                          size: 32,
                                          color: AppColors.error,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          'حدث خطأ أثناء التحميل',
                                          style: TextStyle(
                                            fontSize: 14,
                                            color: AppColors.error,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        const SizedBox(height: 16),
                                        TextButton(
                                          onPressed: () {
                                            context.read<AppBloc>().add(
                                              const AppInitialized(),
                                            );
                                          },
                                          style: TextButton.styleFrom(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 24,
                                              vertical: 12,
                                            ),
                                          ),
                                          child: Text(
                                            'إعادة المحاولة',
                                            style: TextStyle(
                                              fontSize: 14,
                                              color: AppColors.primary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    );
                                  }

                                  // Default state - show nothing
                                  return const SizedBox.shrink();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Bottom version info
                      Padding(
                        padding: const EdgeInsets.only(bottom: 24),
                        child: Text(
                          'الإصدار 1.0.0',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.secondary.withOpacity(0.7),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}