import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class ActionSlot extends StatefulWidget {
  const ActionSlot({
    required this.label,
    required this.isUsable,
    required this.isSelected,
    this.imagePath,
    this.icon,
    this.chargeCost = 0,
    this.onTap,
    this.allowTapWhenUnusable = false,
    super.key,
  });

  final String label;
  final bool isUsable;
  final bool isSelected;
  final String? imagePath;
  final IconData? icon;
  final int chargeCost;
  final VoidCallback? onTap;

  // When true, taps are still delivered while isUsable is false. Used by skill slots so the
  // player can open a skill's details (description, charge cost) even when they can't
  // currently afford to cast it.
  final bool allowTapWhenUnusable;

  @override
  State<ActionSlot> createState() => _ActionSlotState();
}

class _ActionSlotState extends State<ActionSlot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pressController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 180),
    );
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 1, end: 0.95).chain(
          CurveTween(curve: Curves.easeOut),
        ),
        weight: 30,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.95, end: 1.05).chain(
          CurveTween(curve: Curves.easeOutBack),
        ),
        weight: 40,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 1.05, end: 1).chain(
          CurveTween(curve: Curves.easeInOut),
        ),
        weight: 30,
      ),
    ]).animate(_pressController);
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  Future<void> _handleTap() async {
    if (widget.onTap == null) {
      return;
    }
    if (!widget.isUsable && !widget.allowTapWhenUnusable) {
      return;
    }
    await HapticFeedback.selectionClick();
    unawaited(_pressController.forward(from: 0));
    widget.onTap!.call();
  }

  @override
  Widget build(BuildContext context) {
    final double opacity;
    if (!widget.isUsable) {
      opacity = 0.5;
    } else {
      opacity = 1.0;
    }

    return AnimatedBuilder(
      animation: _pressController,
      builder: (context, child) {
        return Transform.scale(
          scale: _scaleAnimation.value,
          child: child,
        );
      },
      child: Opacity(
        opacity: opacity,
        child: AppContainer(
          showBorder: widget.isSelected,
          borderColor: AppColorType.secondary,
          borderWidth: 3,
          onTap: () {
            unawaited(_handleTap());
          },
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.imagePath != null)
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(
                        AppRadius.smallRadius,
                      ),
                      child: Image.asset(
                        widget.imagePath!,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: AppSpacing.xs,
                      right: AppSpacing.xs,
                      child: AppContainer(
                        customRadius: 4,
                        backgroundColor: AppColorType.primaryDark,
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                          vertical: AppSpacing.xxs,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const AppIcon(
                              icon: Icons.flash_on,
                              size: 15,
                              color: AppColorType.ternary,
                            ),
                            const SizedBox(width: AppSpacing.xxs),
                            AppText.medium(
                              '${widget.chargeCost}',
                              colorType: AppColorType.ternary,
                              boldText: true,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              else if (widget.icon != null)
                Icon(widget.icon, size: 32),
            ],
          ),
        ),
      ),
    );
  }
}
