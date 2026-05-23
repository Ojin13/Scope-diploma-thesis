import 'package:flutter/material.dart';
import 'package:scope/features/arena/domain/usecases/grant_arena_victory_reward_usecase.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_design/scope_design.dart';

class PvpVictoryResultScreen extends StatelessWidget {
  const PvpVictoryResultScreen({
    required this.goldEarned,
    required this.levelDifference,
    required this.onContinue,
    super.key,
  });

  final int goldEarned;

  final int levelDifference;

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Icon(
            Icons.emoji_events,
            size: 80,
            color: Theme.of(
              context,
            ).extension<AppColors>()?.getColor(AppColorType.ternary),
          ),
          const SizedBox(height: AppSpacing.md),
          AppText.heading(
            'Victory!',
            color: AppColorType.ternary,
            fontFamily: AppFontFamily.eightBitDragon,
          ),
          const SizedBox(height: AppSpacing.xl),
          _GoldRewardSection(
            goldEarned: goldEarned,
            levelDifference: levelDifference,
          ),
          const Spacer(),
          AppButton.largePrimary(
            text: 'Continue',
            onPressed: onContinue,
            fullWidth: true,
          ),
        ],
      ),
    );
  }
}

class _GoldRewardSection extends StatelessWidget {
  const _GoldRewardSection({
    required this.goldEarned,
    required this.levelDifference,
  });

  final int goldEarned;
  final int levelDifference;

  @override
  Widget build(BuildContext context) {
    if (goldEarned <= 0) {
      return AppText.medium(
        'Daily arena reward limit reached.',
        colorType: AppColorType.textLight,
        textAlign: TextAlign.center,
      );
    }

    final bonusPercent = (levelDifference * arenaLevelDifferenceBonusRate * 100)
        .round();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GoldAmount(
              customGoldAmount: goldEarned,
              staticLabel: true,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppText.body(' earned', colorType: AppColorType.textLight),
          ],
        ),
        if (levelDifference > 0) ...[
          const SizedBox(height: AppSpacing.md),
          AppContainer(
            backgroundColor: AppColorType.ternaryTransparent,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.trending_up_rounded,
                  size: 18,
                  color: Theme.of(
                    context,
                  ).extension<AppColors>()?.getColor(AppColorType.ternary),
                ),
                const SizedBox(width: AppSpacing.xs),
                AppText.small(
                  'Underdog bonus: +$bonusPercent% '
                  '($levelDifference levels higher)',
                  colorType: AppColorType.ternary,
                  boldText: true,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
