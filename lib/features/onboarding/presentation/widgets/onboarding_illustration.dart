import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class OnboardingIllustration extends StatefulWidget {
  final String type;
  final bool isActive;

  const OnboardingIllustration({
    Key? key,
    required this.type,
    required this.isActive,
  }) : super(key: key);

  @override
  State<OnboardingIllustration> createState() => _OnboardingIllustrationState();
}

class _OnboardingIllustrationState extends State<OnboardingIllustration>
    with TickerProviderStateMixin {
  late AnimationController _floatingController;
  late AnimationController _pulseController;
  late Animation<double> _floatingAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimations();
  }

  void _initializeAnimations() {
    _floatingController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _floatingAnimation = Tween<double>(
      begin: -10.0,
      end: 10.0,
    ).animate(CurvedAnimation(
      parent: _floatingController,
      curve: Curves.easeInOut,
    ));

    _pulseAnimation = Tween<double>(
      begin: 0.95,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _pulseController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimations() {
    if (widget.isActive) {
      _floatingController.repeat(reverse: true);
      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(OnboardingIllustration oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _startAnimations();
    } else if (!widget.isActive && oldWidget.isActive) {
      _floatingController.stop();
      _pulseController.stop();
    }
  }

  @override
  void dispose() {
    _floatingController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_floatingAnimation, _pulseAnimation]),
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _floatingAnimation.value),
          child: Transform.scale(
            scale: _pulseAnimation.value,
            child: _buildIllustration(),
          ),
        );
      },
    );
  }

  Widget _buildIllustration() {
    switch (widget.type) {
      case 'welcome':
        return _buildWelcomeIllustration();
      case 'learning':
        return _buildLearningIllustration();
      case 'ai_tools':
        return _buildAIToolsIllustration();
      case 'community':
        return _buildCommunityIllustration();
      default:
        return _buildDefaultIllustration();
    }
  }

  Widget _buildWelcomeIllustration() {
    return Container(
      width: 280,
      height: 280,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary.withOpacity(0.1),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circles
          for (int i = 0; i < 3; i++)
            Container(
              width: 200 - (i * 40.0),
              height: 200 - (i * 40.0),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.3 - (i * 0.1)),
                  width: 2,
                ),
              ),
            ),

          // Center icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Icon(
              Icons.rocket_launch_rounded,
              size: 40,
              color: AppColors.textOnPrimary,
            ),
          ),

          // Floating elements
          ..._buildFloatingElements([
            {'icon': Icons.star, 'position': const Offset(-80, -80)},
            {'icon': Icons.lightbulb, 'position': const Offset(80, -60)},
            {'icon': Icons.trending_up, 'position': const Offset(-70, 70)},
            {'icon': Icons.school, 'position': const Offset(90, 80)},
          ]),
        ],
      ),
    );
  }

  Widget _buildLearningIllustration() {
    return Container(
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: AppColors.secondary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(32),
            ),
          ),

          // Main book
          Container(
            width: 120,
            height: 160,
            decoration: BoxDecoration(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondary.withOpacity(0.3),
                  offset: const Offset(0, 8),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.menu_book_rounded,
                  size: 40,
                  color: AppColors.textOnPrimary,
                ),
                const SizedBox(height: 8),
                Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textOnPrimary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.textOnPrimary.withOpacity(0.7),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),

          // Floating knowledge elements
          ..._buildFloatingElements([
            {'icon': Icons.psychology, 'position': const Offset(-90, -70)},
            {'icon': Icons.science, 'position': const Offset(90, -50)},
            {'icon': Icons.analytics, 'position': const Offset(-80, 80)},
            {'icon': Icons.workspace_premium, 'position': const Offset(85, 85)},
          ]),
        ],
      ),
    );
  }

  Widget _buildAIToolsIllustration() {
    return Container(
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background grid
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(24),
            ),
          ),

          // Center AI brain
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.accent.withOpacity(0.3),
                  offset: const Offset(0, 6),
                  blurRadius: 16,
                ),
              ],
            ),
            child: Icon(
              Icons.psychology_rounded,
              size: 50,
              color: AppColors.textPrimary,
            ),
          ),

          // Connected nodes
          ..._buildConnectedNodes(),

          // Floating AI elements
          ..._buildFloatingElements([
            {'icon': Icons.auto_awesome, 'position': const Offset(-70, -90)},
            {'icon': Icons.smart_toy, 'position': const Offset(85, -75)},
            {'icon': Icons.insights, 'position': const Offset(-95, 70)},
            {'icon': Icons.dashboard_customize, 'position': const Offset(80, 90)},
          ]),
        ],
      ),
    );
  }

  Widget _buildCommunityIllustration() {
    return Container(
      width: 280,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background network
          Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.05),
              shape: BoxShape.circle,
            ),
          ),

          // Center community hub
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.3),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Icon(
              Icons.groups_rounded,
              size: 40,
              color: AppColors.textOnPrimary,
            ),
          ),

          // Connected people
          ..._buildCommunityNodes(),

          // Network connections
          ..._buildNetworkLines(),
        ],
      ),
    );
  }

  Widget _buildDefaultIllustration() {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.star_rounded,
        size: 80,
        color: AppColors.primary,
      ),
    );
  }

  List<Widget> _buildFloatingElements(List<Map<String, dynamic>> elements) {
    return elements.map((element) {
      return Positioned(
        left: 140 + element['position'].dx,
        top: 140 + element['position'].dy,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.background,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.border),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow,
                offset: const Offset(0, 2),
                blurRadius: 4,
              ),
            ],
          ),
          child: Icon(
            element['icon'],
            size: 16,
            color: AppColors.primary,
          ),
        ),
      );
    }).toList();
  }

  List<Widget> _buildConnectedNodes() {
    final positions = [
      const Offset(-60, -30),
      const Offset(60, -30),
      const Offset(-60, 30),
      const Offset(60, 30),
    ];

    return positions.map((position) {
      return Positioned(
        left: 140 + position.dx - 16,
        top: 140 + position.dy - 16,
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: AppColors.secondary,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.widgets_rounded,
            size: 16,
            color: AppColors.textOnPrimary,
          ),
        ),
      );
    }).toList();
  }

  List<Widget> _buildCommunityNodes() {
    final positions = [
      const Offset(-80, -40),
      const Offset(80, -40),
      const Offset(-80, 40),
      const Offset(80, 40),
      const Offset(0, -90),
      const Offset(0, 90),
    ];

    return positions.asMap().entries.map((entry) {
      final index = entry.key;
      final position = entry.value;

      return Positioned(
        left: 140 + position.dx - 20,
        top: 140 + position.dy - 20,
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: index.isEven ? AppColors.secondary : AppColors.accent,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.person_rounded,
            size: 20,
            color: AppColors.textOnPrimary,
          ),
        ),
      );
    }).toList();
  }

  List<Widget> _buildNetworkLines() {
    return [
      // Lines connecting community nodes to center
      CustomPaint(
        size: const Size(280, 280),
        painter: NetworkLinesPainter(),
      ),
    ];
  }
}

class NetworkLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final positions = [
      const Offset(-80, -40),
      const Offset(80, -40),
      const Offset(-80, 40),
      const Offset(80, 40),
      const Offset(0, -90),
      const Offset(0, 90),
    ];

    for (final position in positions) {
      final nodePosition = Offset(
        center.dx + position.dx,
        center.dy + position.dy,
      );
      canvas.drawLine(center, nodePosition, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}