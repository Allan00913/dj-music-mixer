import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import '../../widgets/common/dj_slider.dart';
import '../../widgets/common/dj_knob.dart';
import '../../widgets/common/dj_button.dart';
import '../../providers/mixer_state.dart';

class ChannelFaderWidget extends StatelessWidget {
  final ChannelState channel;
  final ValueChanged<double>? onVolumeChanged;
  final ValueChanged<double>? onEqLowChanged;
  final ValueChanged<double>? onEqMidChanged;
  final ValueChanged<double>? onEqHighChanged;
  final VoidCallback? onMutePressed;
  final VoidCallback? onSoloPressed;

  const ChannelFaderWidget({
    super.key,
    required this.channel,
    this.onVolumeChanged,
    this.onEqLowChanged,
    this.onEqMidChanged,
    this.onEqHighChanged,
    this.onMutePressed,
    this.onSoloPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            channel.name,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          DjSlider(
            value: channel.volume,
            onChanged: onVolumeChanged,
            activeColor: _getChannelColor(),
            showValue: true,
          ),
          const SizedBox(height: 12),
          DjKnob(
            value: channel.eqLow,
            onChanged: onEqLowChanged,
            label: 'LOW',
            color: _getChannelColor(),
            size: 40,
          ),
          const SizedBox(height: 4),
          DjKnob(
            value: channel.eqMid,
            onChanged: onEqMidChanged,
            label: 'MID',
            color: _getChannelColor(),
            size: 40,
          ),
          const SizedBox(height: 4),
          DjKnob(
            value: channel.eqHigh,
            onChanged: onEqHighChanged,
            label: 'HIGH',
            color: _getChannelColor(),
            size: 40,
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DjButton(
                label: 'M',
                isActive: channel.isMuted,
                onPressed: onMutePressed,
                size: 28,
              ),
              const SizedBox(width: 8),
              DjButton(
                label: 'S',
                isActive: channel.isSolo,
                onPressed: onSoloPressed,
                size: 28,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getChannelColor() {
    switch (channel.index) {
      case 0:
        return AppColors.channelDrums;
      case 1:
        return AppColors.channelVocals;
      case 2:
        return AppColors.channelInst;
      case 3:
        return AppColors.channelLoop;
      default:
        return AppColors.primary;
    }
  }
}