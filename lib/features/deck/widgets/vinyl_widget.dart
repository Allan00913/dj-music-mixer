import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class VinylWidget extends StatefulWidget {
  final double rotation;
  final bool isPlaying;
  final VoidCallback? onTap;
  final double size;

  const VinylWidget({
    super.key,
    this.rotation = 0.0,
    this.isPlaying = false,
    this.onTap,
    this.size = 200,
  });

  @override
  State<VinylWidget> createState() => _VinylWidgetState();
}

class _VinylWidgetState extends State<VinylWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    if (widget.isPlaying) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(VinylWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !oldWidget.isPlaying) {
      _controller.repeat();
    } else if (!widget.isPlaying && oldWidget.isPlaying) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final currentRotation =
              widget.rotation + (widget.isPlaying ? _controller.value * 2 * math.pi : 0.0);
          return Transform.rotate(
            angle: currentRotation,
            child: CustomPaint(
              size: Size(widget.size, widget.size),
              painter: _VinylPainter(),
            ),
          );
        },
      ),
    );
  }
}

class _VinylPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;

    final outerRingPaint = Paint()
      ..color = AppColors.surface
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius, outerRingPaint);

    final vinylPaint = Paint()
      ..color = const Color(0xFF1A1A2E)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.95, vinylPaint);

    final groovePaint = Paint()
      ..color = AppColors.surfaceLight.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    for (var i = 1; i < 20; i++) {
      canvas.drawCircle(center, radius * 0.3 + (i * radius * 0.03), groovePaint);
    }

    final labelPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.35, labelPaint);

    final labelInnerPaint = Paint()
      ..color = AppColors.background
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.1, labelInnerPaint);

    final spindlePaint = Paint()
      ..color = AppColors.surfaceLight
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, radius * 0.03, spindlePaint);

    final labelTextPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final textSpan = TextSpan(
      text: '♪',
      style: TextStyle(
        color: Colors.white,
        fontSize: radius * 0.15,
        fontWeight: FontWeight.bold,
      ),
    );
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - textPainter.width / 2,
        center.dy - textPainter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}