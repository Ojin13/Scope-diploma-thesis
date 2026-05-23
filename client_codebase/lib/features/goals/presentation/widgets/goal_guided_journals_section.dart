import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/goal_guided_journal_status.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class GoalGuidedJournalsSection extends StatelessWidget {
  const GoalGuidedJournalsSection({required this.goal, super.key});

  final Goal goal;

  @override
  Widget build(BuildContext context) {
    if (goal.connectedGuidedJournals.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.auto_stories_outlined,
              color: AppColorType.ternary,
              size: AppSpacing.mdx,
            ),
            const SizedBox(width: AppSpacing.sm),
            AppText.medium(
              'Progress Reflection',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xxs),
        AppText.small(
          "Take some time to reflect on your progress. This will help you to see how far you've come.",
          colorType: AppColorType.textDark,
        ),
        const SizedBox(height: AppSpacing.sm),
        ...goal.connectedGuidedJournals.map(
          (gj) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _GuidedJournalTile(goal: goal, journalStatus: gj),
          ),
        ),
      ],
    );
  }
}

class _GuidedJournalTile extends StatelessWidget {
  const _GuidedJournalTile({
    required this.goal,
    required this.journalStatus,
  });

  final Goal goal;
  final GoalGuidedJournalStatus journalStatus;

  TimePeriod _deriveTimePeriod(Goal goal) {
    return goal.timePeriod;
  }

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      padding: const EdgeInsets.all(AppSpacing.smx),
      onTap: () {
        final timePeriod = _deriveTimePeriod(goal);
        final entryId = journalStatus.journalEntryId;
        if (entryId != null) {
          GuidedJournalEntryRoute.fromTimePeriod(
            questionSetId: journalStatus.guidedJournalQuestionSetId,
            timePeriod: timePeriod,
            entryId: entryId,
            goalId: goal.id,
          ).push<void>(context);
        } else {
          GuidedJournalEntryRoute.fromTimePeriod(
            questionSetId: journalStatus.guidedJournalQuestionSetId,
            timePeriod: timePeriod,
            goalId: goal.id,
          ).push<void>(context);
        }
      },
      backgroundColor: AppColorType.container,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AppContainer(
              padding: EdgeInsets.all(AppSpacing.sm),
              backgroundColor: AppColorType.ternaryTransparent,
              child: AppIcon(
                icon: Icons.auto_stories_outlined,
                color: AppColorType.ternary,
                size: 30,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText.medium(
                    journalStatus.questionSetName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    colorType: AppColorType.textPrimary,
                    boldText: true,
                  ),
                  const SizedBox(height: AppSpacing.xxs),
                  AppText.small(
                    'Guided journal to help you reflect on your progress towards this goal.',
                    colorType: AppColorType.textLight,
                  ),
                ],
              ),
            ),

            Center(
              child: Padding(
                padding: const EdgeInsets.only(left: AppSpacing.md),
                child: AppIcon(
                  icon: journalStatus.isCompleted
                      ? Icons.check_circle_rounded
                      : Icons.chevron_right_rounded,
                  color: journalStatus.isCompleted
                      ? AppColorType.ternary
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
