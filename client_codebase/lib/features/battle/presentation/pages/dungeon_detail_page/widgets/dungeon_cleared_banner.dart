import 'package:flutter/material.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class DungeonClearedBanner extends StatelessWidget {
  const DungeonClearedBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      backgroundColor: AppColorType.primaryTransparent,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          const AppIcon(
            icon: Icons.emoji_events_rounded,
            color: AppColorType.progressGreen,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText.body(
                  'Dungeon Cleared',
                  boldText: true,
                  colorType: AppColorType.progressGreen,
                ),
                const SizedBox(height: AppSpacing.xxs),
                AppText.small(
                  'You have defeated this dungeon boss.',
                  colorType: AppColorType.progressGreen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
