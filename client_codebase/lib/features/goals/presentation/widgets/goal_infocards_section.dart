import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class GoalInfocardsSection extends StatelessWidget {
  const GoalInfocardsSection({required this.goal, super.key});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    if (goal.connectedInfocards.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.chat,
              color: AppColorType.secondary,
              size: AppSpacing.mdx,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppText.medium(
              'Goal related Scroll',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxs),
        AppText.small(
          'Something interesting to read to get a better understanding of the goal context.',
          colorType: AppColorType.textDark,
        ),
        const SizedBox(height: AppSpacing.sm),
        ...goal.connectedInfocards.map(
          (infocard) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _InfocardTile(infocard: infocard),
          ),
        ),
      ],
    );
  }
}

class _InfocardTile extends StatelessWidget {
  const _InfocardTile({required this.infocard});

  final Infocard infocard;

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.smx),
      onTap: () {
        InfocardDetailRoute(infocardId: infocard.id).push<void>(context);
      },
      backgroundColor: AppColorType.container,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppContainer(
              padding: EdgeInsets.all(AppSpacing.sm),
              backgroundColor: AppColorType.secondaryTransparent,
              child: AppIcon(
                icon: Icons.menu_book,
                color: AppColorType.secondary,
                size: 30,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.medium(
                    infocard.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    colorType: AppColorType.textPrimary,
                    boldText: true,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  AppText.small(
                    infocard.content,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    colorType: AppColorType.textLight,
                  ),
                ],
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(left: AppSpacing.md),
                child: AppIcon(
                  icon: infocard.isRead
                      ? Icons.check_circle_rounded
                      : Icons.chevron_right_rounded,
                  color: infocard.isRead
                      ? AppColorType.secondary
                      : AppColorType.textDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
