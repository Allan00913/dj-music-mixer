import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../core/constants/app_constants.dart';

class DjSlider extends StatefulWidget {
  final double value;
  final ValueChanged<double>? onChanged;
  final ValueChanged<double>? onChangeStart;
  final ValueChanged<double>? onChangeEnd;
  final double min;
  final double max;
  final String? label;
  final Color? activeColor;
  final bool vertical;
  final bool showValue;
  final bool enabled;

  const DjSlider({
    super.key,
    this.value = 0.5,
    this.onChanged,
    this.onChangeStart,
    this.onChangeEnd,
    this.min = 0.0,
    this.max = 1.0,
    this.label,
    this.activeColor,
    this.vertical = true,
    this.showValue = false,
    this.enabled = true,
  });

  @override
  State<DjSlider> createState() => _DjSliderState();
}

class _DjSliderState extends State<DjSlider> {
  bool _isDragging = false;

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
        if (widget.vertical)
          _buildVerticalSlider()
        else
          _buildHorizontalSlider(),
        if (widget.showValue)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              (widget.value * 100).toStringAsFixed(0),
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 10,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildVerticalSlider() {
    final trackHeight = AppConstants.faderHeight;
    final valueRatio = (widget.value - widget.min) / (widget.max - widget.min);
    final thumbPosition = trackHeight * (1 - valueRatio);

    return GestureDetector(
      onVerticalDragStart: _handleDragStart,
      onVerticalDragUpdate: _handleDragUpdate,
      onVerticalDragEnd: _handleDragEnd,
      child: Container(
        width: 40,
        height: trackHeight + 20,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 8,
              decoration: BoxDecoration(
                color: AppColors.faderTrack,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Positioned(
              bottom: thumbPosition,
              child: Container(
                width: 32,
                height: 20,
                decoration: BoxDecoration(
                  color: widget.enabled
                      ? (widget.activeColor ?? AppColors.faderThumb)
                      : AppColors.textMuted,
                  borderRadius: BorderRadius.circular(4),
                  boxShadow: widget.enabled
                      ? [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: Container(
                    width: 16,
                    height: 2,
                    color: AppColors.surface,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHorizontalSlider() {
    final trackWidth = 200.0;
    final valueRatio = (widget.value - widget.min) / (widget.max - widget.min);
    final thumbPosition = trackWidth * valueRatio;

    return GestureDetector(
      onHorizontalDragStart: _handleDragStart,
      onHorizontalDragUpdate: _handleDragUpdate,
      onHorizontalDragEnd: _handleDragEnd,
      child: Container(
        height: 40,
        width: trackWidth + 20,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            Container(
              height: 8,
              width: trackWidth,
              decoration: BoxDecoration(
                color: AppColors.faderTrack,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Positioned(
              left: thumbPosition,
              child: Container(
                width: 20,
                height: 32,
                decoration: BoxDecoration(
                  color: widget.enabled
                      ? (widget.activeColor ?? AppColors.faderThumb)
                      : AppColors.textMuted,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _handleDragStart(DragStartDetails details) {
    if (!widget.enabled) return;
    setState(() => _isDragging = true);
    widget.onChangeStart?.call(widget.value);
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    if (!widget.enabled || !_isDragging) return;
    
    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return;
    
    final localPosition = box.globalToLocal(details.globalPosition);
    double newValue;
    
    if (widget.vertical) {
      final trackHeight = AppConstants.faderHeight;
      final ratio = 1 - ((localPosition.dy - 10) / trackHeight).clamp(0.0, 1.0);
      newValue = widget.min + ratio * (widget.max - widget.min);
    } else {
      final trackWidth = 200.0;
      final ratio = ((localPosition.dx - 10) / trackWidth).clamp(0.0, 1.0);
      newValue = widget.min + ratio * (widget.max - widget.min);
    }
    
    widget.onChanged?.call(newValue);
  }

  void _handleDragEnd(DragEndDetails details) {
    if (!widget.enabled) return;
    setState(() => _isDragging = false);
    widget.onChangeEnd?.call(widget.value);
  }
}