import 'package:flutter/material.dart';
import 'package:scope/features/profile/domain/models/user_level.dart';
import 'package:scope_design/scope_design.dart';

class UserLevelProgress extends StatelessWidget {
  const UserLevelProgress({required this.userLevel, this.rank, super.key});
  final UserLevel userLevel;
  final int? rank;

  @override
  Widget build(BuildContext context) {
    return AppProgressBar(
      value: (userLevel.totalExp - userLevel.currentLevelExp).toDouble(),
      maxValue: (userLevel.nextLevelExp - userLevel.currentLevelExp).toDouble(),
      height: 10,
      labelAbove: true,
      customLabel: Row(
        children: [
          AppText.medium(
            'Level ${userLevel.level}',
            colorType: AppColorType.textPrimary,
          ),
          if (rank != null) ...[
            const SizedBox(width: AppSpacing.sm),
            AppText.small(
              'Rank #$rank',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ],
        ],
      ),
      trailingValue: true,
      trailingValueSuffix: ' XP',
      backgroundColor: AppColorType.black,
      foregroundColor: AppColorType.progressYellow,
      numberOfDividers: 4,
    );
  }
}
