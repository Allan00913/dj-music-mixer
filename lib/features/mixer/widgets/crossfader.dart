import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/utils/audio_utils.dart';
import '../../../providers/mixer_state.dart';

class CrossfaderWidget extends StatefulWidget {
  final double position;
  final ValueChanged<double>? onChanged;
  final CrossfaderCurve curve;
  final double width;

  const CrossfaderWidget({
    super.key,
    this.position = 0.5,
    this.onChanged,
    this.curve = CrossfaderCurve.smooth,
    this.width = 200,
  });

  @override
  State<CrossfaderWidget> createState() => _CrossfaderWidgetState();
}

class _CrossfaderWidgetState extends State<CrossfaderWidget> {
  bool _isDragging = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: _handleDragStart,
      onHorizontalDragUpdate: _handleDragUpdate,
      onHorizontalDragEnd: _handleDragEnd,
      child: Container(
        height: 60,
        width: widget.width + 20,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              height: 8,
              width: widget.width,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Positioned(
              left: _calculateThumbPosition(),
              child: _buildThumb(),
            ),
            Positioned(
              left: 0,
              child: _buildLabel('A'),
            ),
            Positioned(
              right: 0,
              child: _buildLabel('B'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThumb() {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.faderThumb,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: 20,
          height: 2,
          color: AppColors.surface,
        ),
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  double _calculateThumbPosition() {
    final trackWidth = widget.width - 40;
    double adjustedPosition;
    
    if (widget.curve == CrossfaderCurve.smooth) {
      final centerPos = widget.position * 2 - 1;
      final equalPower = AudioUtils.equalPowerFade((centerPos + 1) / 2);
      adjustedPosition = equalPower * trackWidth;
    } else {
      adjustedPosition = widget.position * trackWidth;
    }
    
    return adjustedPosition.clamp(0, trackWidth);
  }

  void _handleDragStart(DragStartDetails details) {
    setState(() => _isDragging = true);
  }

  void _handleDragUpdate(DragUpdateDetails details) {
    final box = context.findRenderObject() as RenderBox?;
    if (box == null) return;

    final localPosition = box.globalToLocal(details.globalPosition);
    final trackWidth = widget.width - 40;
    final ratio = ((localPosition.dx - 20) / trackWidth).clamp(0.0, 1.0);
    
    widget.onChanged?.call(ratio);
  }

  void _handleDragEnd(DragEndDetails details) {
    setState(() => _isDragging = false);
  }
}