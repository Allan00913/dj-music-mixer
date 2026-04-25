import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';

class DjKnob extends StatefulWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final double min;
  final double max;
  final String? label;
  final Color? color;
  final double size;
  final bool showValue;
  final bool biPolar;
  final bool enabled;

  const DjKnob({
    super.key,
    this.value = 0.5,
    this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.min = 0.0,
    this.max = 1.0,
    this.label,
    this.color,
    this.size = AppConstants.knobSize,
    this.showValue = false,
    this.biPolar = false,
    this.enabled = true,
  });

  @override
  State<DjKnob> createState() => _DjKnobState();
}

class _DjKnobState extends State<DjKnob> {
  bool _isDragging = false;
  double _startY = 0;
  double _startValue = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null) ...[
          Text(
            widget.label!,
            style: TextStyle(
              color: widget.enabled
                  ? AppColors.textSecondary
                  : AppColors.textMuted,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
        ],
        GestureDetector(
          onVerticalDragStart: _handleDragStart,
          onVerticalDragUpdate: _handleDragUpdate,
          onVerticalDragEnd: _handleDragEnd,
          child: Container(
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surface,
              border: Border.all(
                color: widget.enabled
                    ? (widget.color ?? AppColors.primary)
                    : AppColors.textMuted,
                width: 2,
              ),
              boxShadow: widget.enabled
                  ? [
                      BoxShadow(
                        color: (widget.color ?? AppColors.primary)
                            .withOpacity(0.3),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: CustomPaint(
              painter: _KnobPainter(
                value: widget.value,
                minValue: widget.min,
                maxValue: widget.max,
                color: widget.enabled
                    ? (widget.color ?? AppColors.primary)
                    : AppColors.textMuted,
                biPolar: widget.biPolar,
              ),
            ),
          ),
        ),
        if (widget.showValue) ...[
          const SizedBox(height: 4),
          Text(
            _formatValue(),
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 10,
            ),
          ),
        ],
      ],
    );
  }

  String _formatValue() {
    final displayValue = widget.value;
    if (widget.biPolar) {
      final signedValue = (displayValue - 0.5) * 2;
      if (signedValue > 0) {
        return '+${(signedValue * widget.max).toStringAsFixed(1)}';
      }
      return '${(signedValue * widget.max.abs()).toStringAsFixed(1)}';
    }
    return (displayValue * widget.max).toStringAsFixed(1);
  }

  void _handleDragStart(DragStartDetails details) {
    if (!widget.enabled) return;
    setState(() {
      _isDragging = true;
      _startY = details.globalPosition.dy;
      _startValue = widget.value;
    });
    widget.onChangeStart?.call(widget.value);
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    if (!widget.enabled || !_isDragging) return;
    
    final delta = (_startY - details.globalPosition.dy) / 100.0;
    final valueDelta = delta * (widget.max - widget.min);
    final newValue = (_startValue + valueDelta).clamp(widget.min, widget.max);
    
    widget.onChanged?.call(newValue);
  }

  void _handleDragEnd(DragEndDetails details) {
    if (!widget.enabled) return;
    setState(() => _isDragging = false);
    widget.onChangeEnd?.call(widget.value);
  }
}

class _KnobPainter extends CustomPainter {
  final double value;
  final double minValue;
  final double maxValue;
  final Color color;
  final bool biPolar;

  _KnobPainter({
    required this.value,
    required this.minValue,
    required this.maxValue,
    required this.color,
    required this.biPolar,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2 - 4;
    
    double angle;
    if (biPolar) {
      final normalizedValue = (value - 0.5) * 2;
      angle = normalizedValue * math.pi * 0.75 - math.pi / 2 - math.pi * 0.25;
    } else {
      final normalizedValue = (value - minValue) / (maxValue - minValue);
      angle = normalizedValue * math.pi * 1.5 - math.pi * 0.75;
    }
    
    final indicatorPaint = Paint()
      ..color = color
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    
    final indicatorLength = radius * 0.6;
    final indicatorEnd = Offset(
      center.dx + math.cos(angle) * indicatorLength,
      center.dy + math.sin(angle) * indicatorLength,
    );
    
    canvas.drawLine(
      center,
      indicatorEnd,
      indicatorPaint,
    );
    
    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    
    canvas.drawCircle(indicatorEnd, 4, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _KnobPainter oldDelegate) {
    return oldDelegate.value != value ||
        oldDelegate.color != color ||
        oldDelegate.biPolar != biPolar;
  }
}