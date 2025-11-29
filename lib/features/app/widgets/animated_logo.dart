import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class AnimatedLogo extends StatefulWidget {
  final double size;
  final bool animate;
  final Color? primaryColor;
  final Color? secondaryColor;

  const AnimatedLogo({
    Key? key,
    this.size = 80,
    this.animate = true,
    this.primaryColor,
    this.secondaryColor,
  }) : super(key: key);

  @override
  State<AnimatedLogo> createState() => _AnimatedLogoState();
}

class _AnimatedLogoState extends State<AnimatedLogo>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    if (widget.animate) {
      _pulseController = AnimationController(
        duration: const Duration(milliseconds: 2000),
        vsync: this,
      );

      _pulseAnimation = Tween<double>(
        begin: 1.0,
        end: 1.05,
      ).animate(CurvedAnimation(
        parent: _pulseController,
        curve: Curves.easeInOut,
      ));

      _pulseController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    if (widget.animate) {
      _pulseController.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = widget.primaryColor ?? AppColors.primary;
    final secondaryColor = widget.secondaryColor ?? AppColors.accent;

    Widget logo = Container(
      width: widget.size,
      height: widget.size,
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(widget.size * 0.2),
        border: Border.all(
          color: AppColors.border,
          width: 2,
        ),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background circle
          Container(
            width: widget.size * 0.8,
            height: widget.size * 0.8,
            decoration: BoxDecoration(
              color: primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
          ),

          // Main logo shape - Letter B and D combined
          CustomPaint(
            size: Size(widget.size * 0.6, widget.size * 0.6),
            painter: BDILogoPainter(
              primaryColor: primaryColor,
              secondaryColor: secondaryColor,
            ),
          ),

          // Center dot
          Container(
            width: widget.size * 0.15,
            height: widget.size * 0.15,
            decoration: BoxDecoration(
              color: secondaryColor,
              shape: BoxShape.circle,
            ),
          ),
        ],
      ),
    );

    if (widget.animate) {
      return AnimatedBuilder(
        animation: _pulseAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _pulseAnimation.value,
            child: logo,
          );
        },
      );
    }

    return logo;
  }
}

class BDILogoPainter extends CustomPainter {
  final Color primaryColor;
  final Color secondaryColor;

  BDILogoPainter({
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill
      ..strokeWidth = 2;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 4;

    // Draw Letter 'B' shape (left side)
    paint.color = primaryColor;
    final bPath = Path()
      ..moveTo(center.dx - radius, center.dy - radius)
      ..lineTo(center.dx, center.dy - radius)
      ..quadraticBezierTo(
        center.dx + radius * 0.5,
        center.dy - radius,
        center.dx + radius * 0.5,
        center.dy - radius * 0.3,
      )
      ..quadraticBezierTo(
        center.dx + radius * 0.5,
        center.dy,
        center.dx,
        center.dy,
      )
      ..quadraticBezierTo(
        center.dx + radius * 0.7,
        center.dy,
        center.dx + radius * 0.7,
        center.dy + radius * 0.3,
      )
      ..quadraticBezierTo(
        center.dx + radius * 0.7,
        center.dy + radius,
        center.dx,
        center.dy + radius,
      )
      ..lineTo(center.dx - radius, center.dy + radius)
      ..close();

    canvas.drawPath(bPath, paint);

    // Draw Letter 'D' shape (right side)
    paint.color = secondaryColor;
    final dPath = Path()
      ..moveTo(center.dx + radius * 0.2, center.dy - radius * 0.8)
      ..lineTo(center.dx + radius * 0.5, center.dy - radius * 0.8)
      ..quadraticBezierTo(
        center.dx + radius,
        center.dy - radius * 0.8,
        center.dx + radius,
        center.dy,
      )
      ..quadraticBezierTo(
        center.dx + radius,
        center.dy + radius * 0.8,
        center.dx + radius * 0.5,
        center.dy + radius * 0.8,
      )
      ..lineTo(center.dx + radius * 0.2, center.dy + radius * 0.8)
      ..close();

    canvas.drawPath(dPath, paint);

    // Draw 'I' line
    paint.color = primaryColor.withOpacity(0.8);
    paint.style = PaintingStyle.stroke;
    paint.strokeWidth = 4;
    canvas.drawLine(
      Offset(center.dx, center.dy - radius * 1.2),
      Offset(center.dx, center.dy + radius * 1.2),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}