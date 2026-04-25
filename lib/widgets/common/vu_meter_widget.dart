import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class VuMeter extends StatelessWidget {
  final double level;
  final bool stereo;
  final double? leftLevel;
  final double? rightLevel;
  final double height;
  final double width;

  const VuMeter({
    super.key,
    this.level = 0.0,
    this.stereo = false,
    this.leftLevel,
    this.rightLevel,
    this.height = 150,
    this.width = 20,
  });

  @override
  Widget build(BuildContext context) {
    if (stereo && leftLevel != null && rightLevel != null) {
      return _buildStereoMeter();
    }
    return _buildSingleMeter(level);
  }

  Widget _buildSingleMeter(double level) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(4),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: List.generate(12, (index) {
            final segmentLevel = (index + 1) / 12;
            final isActive = level >= segmentLevel;
            Color segmentColor;

            if (segmentLevel > 0.85) {
              segmentColor = AppColors.vuRed;
            } else if (segmentLevel > 0.7) {
              segmentColor = AppColors.vuYellow;
            } else {
              segmentColor = AppColors.vuGreen;
            }

            return Expanded(
              child: Container(
                color: isActive ? segmentColor : segmentColor.withOpacity(0.2),
                margin: EdgeInsets.only(bottom: 1),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildStereoMeter() {
    final left = leftLevel ?? 0.0;
    final right = rightLevel ?? 0.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildSingleMeter(left),
        const SizedBox(width: 4),
        _buildSingleMeter(right),
      ],
    );
  }
}