import 'package:flutter/material.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_rewards.dart';
import 'package:scope/features/inventory/presentation/extensions/inventory_presentation_extensions.dart';
import 'package:scope/features/inventory/presentation/widgets/item_list_card.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_design/scope_design.dart';

class BattleResultScreen extends StatelessWidget {
  const BattleResultScreen({
    required this.outcome,
    required this.onContinue,
    this.rewards,
    super.key,
  });

  final BattleOutcome outcome;
  final VoidCallback onContinue;
  final BattleRewards? rewards;

  @override
  Widget build(BuildContext context) {
    final isVictory = outcome.result == BattleResult.victory;

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),
          Icon(
            isVictory ? Icons.emoji_events : Icons.sentiment_dissatisfied,
            size: 80,
            color: Theme.of(context).extension<AppColors>()?.getColor(
              isVictory ? AppColorType.ternary : AppColorType.errorLight,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppText.heading(
            isVictory ? 'Victory!' : 'Defeat',
            color: isVictory ? AppColorType.ternary : AppColorType.errorLight,
            fontFamily: AppFontFamily.eightBitDragon,
          ),
          if (!isVictory) ...[
            const SizedBox(height: AppSpacing.lg),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.mdx),
              child: AppText.body(
                'You were defeated. '
                'Strengthen your habits, get a better gear and try again!',
                textAlign: TextAlign.center,
                colorType: AppColorType.textLight,
                boldText: true,
              ),
            ),
          ],
          if (isVictory && rewards != null) ...[
            const SizedBox(height: AppSpacing.lg),
            _RewardsSection(rewards: rewards!),
          ],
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

class _RewardsSection extends StatelessWidget {
  const _RewardsSection({required this.rewards});

  final BattleRewards rewards;

  @override
  Widget build(BuildContext context) {
    final item = rewards.droppedItem;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GoldAmount(
              customGoldAmount: rewards.goldEarned,
              staticLabel: true,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppText.body(' earned', colorType: AppColorType.textLight),
          ],
        ),
        if (item != null) ...[
          const SizedBox(height: AppSpacing.md),
          AppText.small(
            'Item dropped!',
            colorType: AppColorType.ternary,
            boldText: true,
          ),
          const SizedBox(height: AppSpacing.sm),
          ItemListCard(
            imagePath: item.imagePath,
            title: item.name,
            description: item.description,
            itemTypeLabel: item.itemType.displayName,
            rarity: item.rarity,
            itemLevel: item.itemLevel,
          ),
        ],
      ],
    );
  }
}
