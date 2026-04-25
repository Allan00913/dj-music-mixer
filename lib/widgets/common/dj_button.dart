import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';

class DjButton extends StatefulWidget {
  final VoidCallback? onPressed;
  final bool isActive;
  final String? label;
  final IconData? icon;
  final Color? activeColor;
  final Color? inactiveColor;
  final double size;
  final bool enabled;

  const DjButton({
    super.key,
    this.onPressed,
    this.isActive = false,
    this.label,
    this.icon,
    this.activeColor,
    this.inactiveColor,
    this.size = 48,
    this.enabled = true,
  });

  @override
  State<DjButton> createState() => _DjButtonState();
}

class _DjButtonState extends State<DjButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = widget.isActive
        ? (widget.activeColor ?? AppColors.primary)
        : (widget.inactiveColor ?? AppColors.surface);
    
    final borderColor = widget.isActive
        ? (widget.activeColor ?? AppColors.primary)
        : AppColors.surfaceLight;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTapDown: (_) => setState(() => _isPressed = true),
          onTapUp: (_) {
            setState(() => _isPressed = false);
            widget.onPressed?.call();
          },
          onTapCancel: () => setState(() => _isPressed = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 100),
            width: widget.size,
            height: widget.size,
            decoration: BoxDecoration(
              color: _isPressed
                  ? backgroundColor.withOpacity(0.7)
                  : backgroundColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: widget.enabled ? borderColor : AppColors.textMuted,
                width: 2,
              ),
              boxShadow: widget.isActive && widget.enabled
                  ? [
                      BoxShadow(
                        color: (widget.activeColor ?? AppColors.primary)
                            .withOpacity(0.5),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: widget.icon != null
                ? Icon(
                    widget.icon,
                    color: widget.enabled
                        ? AppColors.textPrimary
                        : AppColors.textMuted,
                    size: widget.size * 0.4,
                  )
                : null,
          ),
        ),
        if (widget.label != null) ...[
          const SizedBox(height: 4),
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
        ],
      ],
    );
  }
}