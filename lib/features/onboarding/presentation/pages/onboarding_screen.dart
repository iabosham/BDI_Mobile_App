import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../features/app/presentation/bloc/app_bloc.dart';
import '../../../../features/language/presentation/bloc/language_bloc.dart';
import '../../domain/entities/onboarding_page.dart';
import '../widgets/onboarding_page_widget.dart';
import '../widgets/language_toggle.dart';
import '../widgets/onboarding_indicator.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  int _currentPage = 0;
  bool _isLastPage = false;

  @override
  void initState() {
    super.initState();
    _initializeControllers();
    _fadeController.forward();
  }

  void _initializeControllers() {
    _pageController = PageController();

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
      _isLastPage = page == OnboardingPage.pages.length - 1;
    });
  }

  void _nextPage() {
    if (_isLastPage) {
      _completeOnboarding();
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skipOnboarding() {
    _completeOnboarding();
  }

  void _completeOnboarding() {
    // Mark onboarding as completed
    context.read<AppBloc>().add(const AppOnboardingCompleted());

    // Navigate to login screen
    context.go(Routes.login);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: AnimatedBuilder(
          animation: _fadeAnimation,
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: SafeArea(
                child: Column(
                  children: [
                    // Top Bar with Language Toggle and Skip
                    _buildTopBar(),

                    // Page Indicator
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: OnboardingIndicator(
                        currentPage: _currentPage,
                        totalPages: OnboardingPage.pages.length,
                      ),
                    ),

                    // Page Content
                    Expanded(
                      child: BlocBuilder<LanguageBloc, LanguageState>(
                        builder: (context, languageState) {
                          String languageCode = 'ar';
                          if (languageState is LanguageLoaded) {
                            languageCode = languageState.currentLanguage.code;
                          }

                          return PageView.builder(
                            controller: _pageController,
                            onPageChanged: _onPageChanged,
                            itemCount: OnboardingPage.pages.length,
                            itemBuilder: (context, index) {
                              final page = OnboardingPage.pages[index];
                              return OnboardingPageWidget(
                                page: page,
                                languageCode: languageCode,
                                isActive: index == _currentPage,
                              );
                            },
                          );
                        },
                      ),
                    ),

                    // Bottom Navigation
                    _buildBottomNavigation(),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Language Toggle
          const LanguageToggle(),

          // Skip Button
          if (!_isLastPage)
            TextButton(
              onPressed: _skipOnboarding,
              style: TextButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
              ),
              child: BlocBuilder<LanguageBloc, LanguageState>(
                builder: (context, state) {
                  final isArabic = state is LanguageLoaded &&
                      state.currentLanguage.code == 'ar';
                  return Text(
                    isArabic ? 'تخطي' : 'Skip',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  );
                },
              ),
            )
          else
            const SizedBox(width: 60), // Placeholder for symmetry
        ],
      ),
    );
  }

  Widget _buildBottomNavigation() {
    return Container(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Navigation Buttons
          Row(
            children: [
              // Previous Button
              if (_currentPage > 0)
                Expanded(
                  child: _buildNavigationButton(
                    onPressed: _previousPage,
                    isSecondary: true,
                    child: BlocBuilder<LanguageBloc, LanguageState>(
                      builder: (context, state) {
                        final isArabic = state is LanguageLoaded &&
                            state.currentLanguage.code == 'ar';
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            if (!isArabic) ...[
                              Icon(
                                Icons.arrow_back_rounded,
                                size: 20,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 8),
                            ],
                            Text(
                              isArabic ? 'السابق' : 'Previous',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                            if (isArabic) ...[
                              const SizedBox(width: 8),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 20,
                                color: AppColors.primary,
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                  ),
                )
              else
                const Expanded(child: SizedBox()),

              const SizedBox(width: 16),

              // Next/Get Started Button
              Expanded(
                flex: _currentPage > 0 ? 1 : 2,
                child: _buildNavigationButton(
                  onPressed: _nextPage,
                  child: BlocBuilder<LanguageBloc, LanguageState>(
                    builder: (context, state) {
                      final isArabic = state is LanguageLoaded &&
                          state.currentLanguage.code == 'ar';

                      final text = _isLastPage
                          ? (isArabic ? 'ابدأ الآن' : 'Get Started')
                          : (isArabic ? 'التالي' : 'Next');

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (isArabic && !_isLastPage) ...[
                            Icon(
                              Icons.arrow_back_rounded,
                              size: 20,
                              color: AppColors.textOnPrimary,
                            ),
                            const SizedBox(width: 8),
                          ],
                          if (_isLastPage) ...[
                            Icon(
                              Icons.rocket_launch_rounded,
                              size: 20,
                              color: AppColors.textOnPrimary,
                            ),
                            const SizedBox(width: 8),
                          ],
                          Text(
                            text,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textOnPrimary,
                            ),
                          ),
                          if (!isArabic && !_isLastPage) ...[
                            const SizedBox(width: 8),
                            Icon(
                              Icons.arrow_forward_rounded,
                              size: 20,
                              color: AppColors.textOnPrimary,
                            ),
                          ],
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButton({
    required VoidCallback onPressed,
    required Widget child,
    bool isSecondary = false,
  }) {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: isSecondary ? AppColors.buttonSecondary : AppColors.buttonPrimary,
        borderRadius: BorderRadius.circular(12),
        border: isSecondary
            ? Border.all(color: AppColors.border)
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          child: Center(child: child),
        ),
      ),
    );
  }
}