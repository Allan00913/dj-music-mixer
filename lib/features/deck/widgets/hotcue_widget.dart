import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../providers/deck_state.dart';

class HotCueWidget extends StatelessWidget {
  final List<HotCue> hotCues;
  final ValueChanged<int>? onHotCuePressed;
  final ValueChanged<int>? onHotCueLongPressed;
  final int maxCues;

  const HotCueWidget({
    super.key,
    this.hotCues = const [],
    this.onHotCuePressed,
    this.onHotCueLongPressed,
    this.maxCues = 8,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: List.generate(maxCues, (index) {
        final cue = index < hotCues.length ? hotCues[index] : null;
        final hasCue = cue?.position != null;
        
        return GestureDetector(
          onTap: () => onHotCuePressed?.call(index),
          onLongPress: () => onHotCueLongPressed?.call(index),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: hasCue ? _getCueColor(index) : AppColors.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: hasCue
                    ? _getCueColor(index)
                    : AppColors.surfaceLight,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                '${index + 1}',
                style: TextStyle(
                  color: hasCue
                      ? Colors.white
                      : AppColors.textMuted,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }

  Color _getCueColor(int index) {
    const colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.channelDrums,
      AppColors.channelVocals,
      AppColors.channelInst,
      AppColors.channelLoop,
      AppColors.success,
      AppColors.warning,
    ];
    return colors[index % colors.length];
  }
}