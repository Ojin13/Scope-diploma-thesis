import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

class GoalDungeonSection extends StatelessWidget {
  const GoalDungeonSection({required this.goal, super.key});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    final dungeonId = goal.premadeDungeonId;
    if (dungeonId == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const SizedBox(height: AppSpacing.md),
        if (goal.dungeonCleared) ...[
          Row(
            children: [
              AppText.medium(
                'Dungeon Cleared',
                boldText: true,
                colorType: AppColorType.ternary,
              ),
              const SizedBox(width: AppSpacing.xs),
              const AppIcon(
                icon: Icons.emoji_events,
                size: AppSpacing.mdx,
                color: AppColorType.ternary,
              ),
            ],
          ),
        ],
        const SizedBox(height: AppSpacing.xs),
        AppText.title(
          goal.dungeonName ?? 'Goal Dungeon',
          colorType: AppColorType.progressOrange,
          fontFamily: AppFontFamily.eightBitDragon,
        ),

        const SizedBox(height: AppSpacing.sm),
        AppText.medium(
          'Test the power of your habits linked to this goal. If you have been consistent you should have no trouble clearing this dungeon. If you struggled with consistency, it will surely be interesting!',
          colorType: AppColorType.textLight,
        ),
        const SizedBox(height: AppSpacing.md),
        FadingEdge(
          isVertical: true,
          fadeStart: false,
          fadeFraction: 0,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return GestureDetector(
                onTap: () => _openDungeon(context, dungeonId),
                child: AppImage.asset(
                  assetPath: 'lib/app/assets/images/dungeon/dungeon_creepy.png',
                  width: constraints.maxWidth,
                  fit: BoxFit.fitWidth,
                  roundTR: true,
                  roundTL: true,
                  roundBL: true,
                  roundBR: true,
                  largeRadius: true,
                ),
              );
            },
          ),
        ),

        const SizedBox(height: AppSpacing.md),

        AppButton.largePrimary(
          text: 'Open Dungeon',
          icon: Icons.shield_rounded,
          iconPadding: const EdgeInsetsGeometry.only(right: AppSpacing.xs),
          fullWidth: true,
          onPressed: () => _openDungeon(context, dungeonId),
        ),
      ],
    );
  }

  void _openDungeon(BuildContext context, String dungeonId) {
    DungeonDetailRoute(
      dungeonId: dungeonId,
      goalId: goal.id,
    ).push<void>(context);
  }
}
