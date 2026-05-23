import 'package:flutter/material.dart';
import 'package:scope/app/ui/modals/reward_unlock_dialog.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope_design/colors/app_colors.dart';

class AchievementUnlockDialog extends StatelessWidget {
  const AchievementUnlockDialog({
    required this.definition,
    super.key,
  });

  final AchievementDefinition definition;

  @override
  Widget build(BuildContext context) {
    return RewardUnlockDialog(
      icon: Icons.emoji_events,
      iconColor: AppColorType.ternary,
      title: 'Achievement\nUnlocked!',
      name: definition.name,
      description: definition.description,
      expReward: definition.expReward,
      goldReward: definition.goldReward,
    );
  }
}
