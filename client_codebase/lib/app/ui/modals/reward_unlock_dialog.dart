import 'dart:math';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:scope/features/tasks/presentation/widgets/exp_amount.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// Confetti + icon + reward display for achievement unlocks, goal
// completions, etc.
class RewardUnlockDialog extends StatefulWidget {
  const RewardUnlockDialog({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.name,
    this.description,
    this.expReward = 0,
    this.goldReward = 0,
    super.key,
  });

  final IconData icon;
  final AppColorType iconColor;
  final String title;
  final String name;
  final String? description;
  final int expReward;
  final int goldReward;

  @override
  State<RewardUnlockDialog> createState() => _RewardUnlockDialogState();
}

class _RewardUnlockDialogState extends State<RewardUnlockDialog> {
  late final ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    )..play();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BaseModal(
          showCloseButton: false,
          content: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                AppIcon(
                      icon: widget.icon,
                      size: 64,
                      color: widget.iconColor,
                    )
                    .animate()
                    .scale(
                      begin: Offset.zero,
                      end: const Offset(1, 1),
                      duration: 500.ms,
                      curve: Curves.easeOutBack,
                    )
                    .fadeIn(duration: 300.ms),
                const SizedBox(height: AppSpacing.md),
                AppText.title(
                  widget.title,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.sm),
                const Divider(),
                const SizedBox(height: AppSpacing.sm),
                AppText.body(
                  widget.name,
                  boldText: true,
                  bigBody: true,
                  textAlign: TextAlign.center,
                  colorType: widget.iconColor,
                ),
                if (widget.description != null) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                    ),
                    child: AppText.body(
                      widget.description,
                      colorType: AppColorType.textLight,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
                if (widget.goldReward > 0 || widget.expReward > 0) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (widget.goldReward > 0) ...[
                        const SizedBox(height: AppSpacing.md),
                        GoldAmount(
                          customGoldAmount: widget.goldReward,
                          customLabel: AppText.body(
                            '+${widget.goldReward} Gold',
                          ),
                        ),
                      ],
                      if (widget.expReward > 0) ...[
                        const SizedBox(width: AppSpacing.md),
                        ExpAmount(
                          customLabel: AppText.body(
                            '+${widget.expReward} EXP',
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
                const SizedBox(height: AppSpacing.md),
                AppButton.largePrimary(
                  text: 'Nice!',
                  onPressed: () => context.pop(),
                ),
              ],
            ),
          ),
        ),
        for (final alignment in const [
          Alignment.topLeft,
          Alignment.topCenter,
          Alignment.topRight,
        ])
          Align(
            alignment: alignment,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirection: pi / 2,
              minBlastForce: 8,
              emissionFrequency: 0.05,
              gravity: 0.1,
              colors: const [
                Color(0xFFFFD700),
                Color(0xFFFFA500),
                Color(0xFFFF6347),
                Color(0xFF7B68EE),
                Color(0xFF00CED1),
                Color(0xFF32CD32),
              ],
            ),
          ),
      ],
    );
  }
}
