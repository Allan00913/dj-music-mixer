import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class WaveformWidget extends StatelessWidget {
  final List<double> waveformData;
  final double progress;
  final double height;
  final Color? playedColor;
  final Color? unplayedColor;
  final VoidCallback? onTap;

  const WaveformWidget({
    super.key,
    this.waveformData = const [],
    this.progress = 0.0,
    this.height = 80,
    this.playedColor,
    this.unplayedColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(4),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: CustomPaint(
            size: Size.infinite,
            painter: _WaveformPainter(
              waveformData: waveformData,
              progress: progress,
              playedColor: playedColor ?? AppColors.primary,
              unplayedColor: unplayedColor ?? AppColors.textMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _WaveformPainter extends CustomPainter {
  final List<double> waveformData;
  final double progress;
  final Color playedColor;
  final Color unplayedColor;

  _WaveformPainter({
    required this.waveformData,
    required this.progress,
    required this.playedColor,
    required this.unplayedColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (waveformData.isEmpty) {
      _drawPlaceholder(canvas, size);
      return;
    }

    final playedPaint = Paint()
      ..color = playedColor
      ..strokeWidth = 1
      ..style = PaintingStyle.fill;

    final unplayedPaint = Paint()
      ..color = unplayedColor
      ..strokeWidth = 1
      ..style = PaintingStyle.fill;

    final barWidth = size.width / waveformData.length;
    final progressX = size.width * progress;

    for (var i = 0; i < waveformData.length; i++) {
      final x = i * barWidth;
      final amplitude = waveformData[i] * size.height * 0.5;
      final barHeight = amplitude.clamp(2.0, size.height * 0.9);

      final paint = x < progressX ? playedPaint : unplayedPaint;
      final rect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(x + barWidth / 2, size.height / 2),
          width: barWidth - 1,
          height: barHeight,
        ),
        const Radius.circular(1),
      );
      canvas.drawRRect(rect, paint);
    }
  }

  void _drawPlaceholder(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = unplayedColor
      ..strokeWidth = 1
      ..style = PaintingStyle.fill;

    final barCount = 200;
    final barWidth = size.width / barCount;

    for (var i = 0; i < barCount; i++) {
      final x = i * barWidth;
      final amplitude = (i % 10 < 5 ? 0.3 : 0.7) * size.height * 0.4;
      final barHeight = amplitude.clamp(2.0, size.height * 0.8);

      final rect = RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(x + barWidth / 2, size.height / 2),
          width: barWidth - 1,
          height: barHeight,
        ),
        const Radius.circular(1),
      );
      canvas.drawRRect(rect, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _WaveformPainter oldDelegate) {
    return oldDelegate.waveformData != waveformData ||
        oldDelegate.progress != progress ||
        oldDelegate.playedColor != playedColor ||
        oldDelegate.unplayedColor != unplayedColor;
  }
}