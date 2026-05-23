import 'package:flutter/material.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_compact_progress_bar.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_dropdown_tasks_section.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_dropdown_title.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_sub_goals_list.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/open_sub_goal_button.dart';
import 'package:scope/features/goals/presentation/widgets/goal_guided_journals_section.dart';
import 'package:scope/features/goals/presentation/widgets/goal_infocards_section.dart';
import 'package:scope/features/goals/presentation/widgets/goal_linked_habits_section.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class GoalHierarchyDropdown extends StatelessWidget {
  const GoalHierarchyDropdown({
    required this.goal,
    required this.siblingSubGoals,
    super.key,
    this.initiallyExpanded = false,
    this.siblingIndexOffset = 0,
  });

  final Goal goal;
  final List<Goal> siblingSubGoals;
  final bool initiallyExpanded;

  // continuous numbering across parent boundaries, month 2 weeks start at 5
  final int siblingIndexOffset;

  bool get _isLocked {
    if (siblingSubGoals.isEmpty) return false;
    return !goal.isAccessible(siblingSubGoals);
  }

  bool get _isPremade => goal.premadeGoalId != null;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: _isLocked ? 0.5 : 1.0,
      child: IgnorePointer(
        ignoring: _isLocked,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildBannerImage(context),
            AppDropdown(
              customTitleWidget: _buildPeriodTitle(),
              initiallyExpanded: initiallyExpanded,
              arrowColor: _isLocked
                  ? AppColorType.textLight
                  : AppColorType.primary,
              leftIcon: _isLocked ? Icons.lock_outline_rounded : null,
              children: [
                _buildProgressBar(context),
                _buildExpandedContent(context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressBar(BuildContext context) {
    if (!_isPremade) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: GoalCompactProgressBar(goal: goal),
    );
  }

  Widget _buildBannerImage(BuildContext context) {
    if (goal.imagePath == null) return const SizedBox.shrink();

    final periodLabel = _buildPeriodOnlyLabel();

    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.baseRadius),
      child: GestureDetector(
        onTap: () {
          GoalDetailRoute(goalId: goal.id).push<void>(context);
        },
        child: SizedBox(
          width: double.infinity,
          height: 150,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                goal.imagePath!,
                fit: BoxFit.cover,
              ),
              ColoredBox(
                color: Colors.black.withValues(alpha: 0.3),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AppText.body(
                      periodLabel,
                      bigBody: true,
                      boldText: true,
                      fontFamily: AppFontFamily.eightBitDragon,
                      outlineColor: AppColorType.black,
                    ),
                    if (_isLocked) ...[
                      const SizedBox(height: AppSpacing.sm),
                      AppText.body(
                        'Locked',
                        boldText: true,
                        fontFamily: AppFontFamily.eightBitDragon,
                        colorType: AppColorType.secondary,
                        outlineColor: AppColorType.black,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _buildPeriodOnlyLabel() {
    final periodType = goal.timePeriod.timePeriodType;

    if (_isPremade) {
      final index = siblingSubGoals.indexWhere((g) => g.id == goal.id);
      final ordinal = siblingIndexOffset + (index < 0 ? 0 : index) + 1;
      return '${periodType.displayName} $ordinal';
    }

    final timeValue = goal.timePeriod.timeValue;
    return switch (periodType) {
      TimePeriodType.year => '${timeValue.year}',
      TimePeriodType.month => '${timeValue.getMonthName()} ${timeValue.year}',
      TimePeriodType.week =>
        'Week ${timeValue.getWeekNumber()} of ${timeValue.year}',
      TimePeriodType.day => timeValue.getDayName(),
    };
  }

  Widget _buildPeriodTitle() {
    final periodLabel = _buildPeriodOnlyLabel();
    final primaryText = goal.name.isNotEmpty ? goal.name : periodLabel;
    return GoalDropdownTitle(
      primaryText: primaryText,
      subtitleText: 'Sub-goal',
      isCompleted: goal.isCompleted,
    );
  }

  Widget _buildExpandedContent(BuildContext context) {
    final showJournals =
        (!goal.isContainer ||
            goal.timePeriod.timePeriodType == TimePeriodType.day) &&
        goal.shouldShowGuidedJournals;
    // week dropdowns surface an open button so name or description can be edited
    final showOpenButton =
        goal.timePeriod.timePeriodType == TimePeriodType.week;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (goal.description.isNotEmpty)
          AppText.body(
            goal.description,
            colorType: AppColorType.textLight,
          ),

        GoalDropdownTasksSection(goal: goal),

        if (_isPremade) ...[
          const SizedBox(height: AppSpacing.mdx),
          GoalLinkedHabitsSection(goal: goal),
        ],

        if (goal.connectedInfocards.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.mdx),
          GoalInfocardsSection(goal: goal),
        ],

        // only inside the retrospection window or when a draft exists
        if (showJournals) ...[
          const SizedBox(height: AppSpacing.mdx),
          GoalGuidedJournalsSection(goal: goal),
        ],

        // premade week goals hide day sub-goals and dungeons here, detail page only
        if (!(_isPremade &&
            goal.timePeriod.timePeriodType == TimePeriodType.week))
          GoalSubGoalsList(goal: goal, mode: GoalSubGoalsListMode.nested),

        if (showOpenButton) ...[
          const SizedBox(height: AppSpacing.sm),
          OpenSubGoalButton(subGoal: goal),
        ],
      ],
    );
  }
}
