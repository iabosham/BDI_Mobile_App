import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/onboarding_page.dart';
import 'onboarding_illustration.dart';

class OnboardingPageWidget extends StatefulWidget {
  final OnboardingPage page;
  final String languageCode;
  final bool isActive;

  const OnboardingPageWidget({
    Key? key,
    required this.page,
    required this.languageCode,
    required this.isActive,
  }) : super(key: key);

  @override
  State<OnboardingPageWidget> createState() => _OnboardingPageWidgetState();
}

class _OnboardingPageWidgetState extends State<OnboardingPageWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
  }

  void _initializeAnimations() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutBack,
    ));
  }

  @override
  void didUpdateWidget(OnboardingPageWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _animationController.forward();
    } else if (!widget.isActive && oldWidget.isActive) {
      _animationController.reset();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isActive) {
      _animationController.forward();
    }

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return FadeTransition(
          opacity: _fadeAnimation,
          child: SlideTransition(
            position: _slideAnimation,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  // Illustration
                  Expanded(
                    flex: 3,
                    child: Center(
                      child: OnboardingIllustration(
                        type: widget.page.illustration,
                        isActive: widget.isActive,
                      ),
                    ),
                  ),

                  // Content
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        // Title
                        Text(
                          widget.page.getTitle(widget.languageCode),
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                            height: 1.3,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 16),

                        // Description
                        Text(
                          widget.page.getDescription(widget.languageCode),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        const SizedBox(height: 24),

                        // Features
                        _buildFeatures(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildFeatures() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.borderLight),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: widget.page.features.asMap().entries.map((entry) {
          final index = entry.key;
          final feature = entry.value;

          return Expanded(
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: _getFeatureColor(index),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _getFeatureIcon(index),
                    color: AppColors.textOnPrimary,
                    size: 24,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  feature,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getFeatureColor(int index) {
    switch (index % 3) {
      case 0:
        return AppColors.primary;
      case 1:
        return AppColors.secondary;
      case 2:
        return AppColors.accent;
      default:
        return AppColors.primary;
    }
  }

  IconData _getFeatureIcon(int index) {
    switch (widget.page.id) {
      case 'welcome':
        switch (index) {
          case 0:
            return Icons.school_rounded;
          case 1:
            return Icons.smart_toy_rounded;
          case 2:
            return Icons.groups_rounded;
          default:
            return Icons.star_rounded;
        }
      case 'learning':
        switch (index) {
          case 0:
            return Icons.book_rounded;
          case 1:
            return Icons.science_rounded;
          case 2:
            return Icons.workspace_premium_rounded;
          default:
            return Icons.star_rounded;
        }
      case 'ai_tools':
        switch (index) {
          case 0:
            return Icons.dashboard_rounded;
          case 1:
            return Icons.analytics_rounded;
          case 2:
            return Icons.psychology_rounded;
          default:
            return Icons.star_rounded;
        }
      case 'community':
        switch (index) {
          case 0:
            return Icons.people_rounded;
          case 1:
            return Icons.support_agent_rounded;
          case 2:
            return Icons.trending_up_rounded;
          default:
            return Icons.star_rounded;
        }
      default:
        return Icons.star_rounded;
    }
  }
}