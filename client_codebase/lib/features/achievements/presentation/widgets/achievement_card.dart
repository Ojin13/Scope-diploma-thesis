import 'package:flutter/material.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/tasks/presentation/widgets/exp_amount.dart';
import 'package:scope/features/tasks/presentation/widgets/gold_amount.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class AchievementCard extends StatelessWidget {
  const AchievementCard({
    required this.definition,
    required this.onTap,
    this.unlockPercentage,
    super.key,
  });

  final AchievementDefinition definition;
  final VoidCallback onTap;
  final double? unlockPercentage;

  @override
  Widget build(BuildContext context) {
    final isRevealed = definition.isRevealed;
    final isUnlocked = definition.isUnlocked;

    return AppContainer(
      backgroundColor: AppColorType.transparent,
      onTap: onTap,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.sm,
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildImage(context, isRevealed: isRevealed),
            const SizedBox(width: AppSpacing.smx),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Flexible(
                        child: AppText.medium(
                          isRevealed ? definition.name : '???',
                          boldText: true,
                          colorType: isUnlocked
                              ? AppColorType.textPrimary
                              : AppColorType.textLight,
                        ),
                      ),
                      if (isUnlocked) ...[
                        const SizedBox(width: AppSpacing.xs),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 1),
                          child: AppIcon(
                            icon: Icons.check_circle,
                            color: AppColorType.primary,
                            size: AppSpacing.md,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  AppText.small(
                    isRevealed ? definition.description : 'Secret achievement',
                    colorType: AppColorType.textLight,
                    maxLines: 2,
                  ),
                  if (_hasMetaInfo()) ...[
                    const SizedBox(height: AppSpacing.xs),
                    _buildMetaRow(),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            const Center(
              child: AppIcon(
                icon: Icons.chevron_right,
                color: AppColorType.textLight,
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _hasMetaInfo() {
    return definition.goldReward > 0 ||
        definition.expReward > 0 ||
        unlockPercentage != null;
  }

  Widget _buildImage(BuildContext context, {required bool isRevealed}) {
    if (!isRevealed) {
      return const AppContainer(
        backgroundColor: AppColorType.inputColor,
        width: 48,
        height: 48,
        child: AppIcon(
          icon: Icons.lock,
          color: AppColorType.textLight,
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.smallRadius),
      child: Image.asset(
        definition.imagePath,
        width: 48,
        height: 48,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return const AppContainer(
            backgroundColor: AppColorType.ternaryTransparent,
            width: 48,
            height: 48,
            child: AppIcon(
              icon: Icons.emoji_events,
              color: AppColorType.ternary,
            ),
          );
        },
      ),
    );
  }

  Widget _buildMetaRow() {
    return Row(
      children: [
        if (definition.goldReward > 0) ...[
          GoldAmount(
            customGoldAmount: definition.goldReward,
            coinSize: 14,
            customLabel: AppText.small('${definition.goldReward}'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
        if (definition.expReward > 0) ...[
          ExpAmount(
            customLabel: AppText.small('${definition.expReward}'),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
        if (unlockPercentage != null) ...[
          const AppIcon(
            icon: Icons.people_outlined,
            color: AppColorType.secondary,
            size: 14,
          ),
          const SizedBox(width: AppSpacing.xs),
          Flexible(
            child: AppText.small(
              '${unlockPercentage!.toStringAsFixed(1)}% users unlocked',
              colorType: AppColorType.textPrimary,
              maxLines: 1,
              overflow: TextOverflow.fade,
              softWrap: false,
            ),
          ),
        ],
      ],
    );
  }
}
