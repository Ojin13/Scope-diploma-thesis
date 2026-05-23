import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/hierarchy_item.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_search.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/container_day_section.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_child_periods_section.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_hierarchy_dropdown.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_period_banner.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_period_divider.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/locked_sub_goal_placeholder.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/open_sub_goal_button.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

// top mode shows sky banners, nested mode uses plain period dividers
enum GoalSubGoalsListMode { top, nested }

class GoalSubGoalsList extends StatelessWidget {
  const GoalSubGoalsList({
    required this.goal,
    required this.mode,
    super.key,
  });

  final Goal goal;
  final GoalSubGoalsListMode mode;

  bool get _isPremade => goal.premadeGoalId != null;
  bool get _isNested => mode == GoalSubGoalsListMode.nested;

  // nested year or month collapses to an open-as-page shortcut
  bool get _useOpenButtonShortcut {
    if (!_isNested) return false;
    final type = goal.timePeriod.timePeriodType;
    return type == TimePeriodType.year || type == TimePeriodType.month;
  }

  // root containers keep their own type, single-period roots step down,
  // premade goals opt out since their hierarchy is explicit
  TimePeriodType? get _childPeriodType {
    if (_isPremade) return null;
    if (goal.isRootParent) return goal.timePeriod.timePeriodType;
    return goal.timePeriod.timePeriodType.childPeriodType;
  }

  // root containers render period slots as page slivers, not inline
  bool get _shouldRenderInlineChildPeriods {
    if (!_isNested) return false;
    if (goal.isRootParent) return false;
    return _childPeriodType != null;
  }

  @override
  Widget build(BuildContext context) {
    if (_useOpenButtonShortcut) {
      return Padding(
        padding: const EdgeInsets.only(top: AppSpacing.sm),
        child: OpenSubGoalButton(subGoal: goal),
      );
    }

    final sortedSubGoals = goal.subGoals.toList()
      ..sort(
        (a, b) => a.timePeriod.timeValue.compareTo(b.timePeriod.timeValue),
      );

    // period sub-goals go to their own slot list, exclude here to avoid dupes
    final childPeriodType = _childPeriodType;
    final nonPeriodSubGoals = childPeriodType != null
        ? sortedSubGoals
              .where((g) => g.timePeriod.timePeriodType != childPeriodType)
              .toList()
        : sortedSubGoals;

    if (_shouldRenderInlineChildPeriods) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.xs),
          GoalChildPeriodsSection(parentGoal: goal),
          if (nonPeriodSubGoals.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xs),
            _buildSubGoals(context, nonPeriodSubGoals),
          ],
        ],
      );
    }

    if (nonPeriodSubGoals.isEmpty && !_isPremade) {
      return const SizedBox.shrink();
    }

    final body = _buildSubGoals(context, nonPeriodSubGoals);
    if (_isNested) {
      return Padding(
        padding: const EdgeInsets.only(top: AppSpacing.xs),
        child: body,
      );
    }
    return body;
  }

  Widget _buildSubGoals(BuildContext context, List<Goal> sortedSubGoals) {
    if (_isPremade) return _buildPremadeSubGoals(context);
    return _buildCustomSubGoals(context, sortedSubGoals);
  }

  Widget _buildPremadeSubGoals(BuildContext context) {
    final premadeGoals = context.read<GoalBloc>().state.premadeGoals;
    final hierarchyItems = buildHierarchyItems(
      parentGoal: goal,
      allPremadeGoals: premadeGoals,
    );

    if (hierarchyItems.isEmpty) return const SizedBox.shrink();

    final activeSiblings = hierarchyItems
        .whereType<ActiveGoal>()
        .map((a) => a.goal)
        .toList();
    final childOffset = _isNested
        ? _computeChildOffsetForChildren(premadeGoals)
        : 0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, item) in hierarchyItems.indexed)
          _buildPremadeRow(
            context: context,
            item: item,
            index: index,
            childOffset: childOffset,
            hierarchyItems: hierarchyItems,
            activeSiblings: activeSiblings,
          ),
      ],
    );
  }

  Widget _buildPremadeRow({
    required BuildContext context,
    required HierarchyItem item,
    required int index,
    required int childOffset,
    required List<HierarchyItem> hierarchyItems,
    required List<Goal> activeSiblings,
  }) {
    final ordinalLabel = '${item.timePeriodType.displayName} ${index + 1}';

    return switch (item) {
      ActiveGoal(:final goal) => _wrapItem(
        header: _isNested || goal.imagePath != null
            ? GoalPeriodDivider(periodType: item.timePeriodType)
            : GoalPeriodBanner(
                periodType: goal.timePeriod.timePeriodType,
                periodStart: goal.timePeriod.timeValue,
                labelOverride: ordinalLabel,
                onTap: goal.timePeriod.timePeriodType == TimePeriodType.day
                    ? null
                    : () =>
                          GoalDetailRoute(goalId: goal.id).push<void>(context),
              ),
        child: GoalHierarchyDropdown(
          goal: goal,
          siblingSubGoals: activeSiblings,
          siblingIndexOffset: childOffset,
        ),
      ),
      LockedPlaceholder(:final premadeGoal) => _wrapItem(
        header: _isNested
            ? GoalPeriodDivider(periodType: item.timePeriodType)
            : premadeGoal.imagePath != null
            ? _buildCustomImageBanner(
                imagePath: premadeGoal.imagePath!,
                label: ordinalLabel,
                subtitle: 'Locked',
                locked: true,
              )
            : GoalPeriodBanner(
                periodType: item.timePeriodType,
                periodStart: goal.timePeriod.timeValue,
                cloudy: true,
                labelOverride: ordinalLabel,
                subtitle: 'Locked',
              ),
        child: LockedSubGoalPlaceholder(
          placeholder: item,
          parentGoal: goal,
          siblingItems: hierarchyItems,
          siblingIndexOffset: childOffset,
        ),
      ),
    };
  }

  Widget _buildCustomSubGoals(
    BuildContext context,
    List<Goal> sortedSubGoals,
  ) {
    final hasContainers = sortedSubGoals.any((g) => g.isContainer);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final subGoal in sortedSubGoals)
          if (hasContainers && subGoal.isContainer)
            ContainerDaySection(
              containerGoal: subGoal,
              siblingSubGoals: sortedSubGoals,
            )
          else
            _wrapItem(
              header: _isNested || subGoal.imagePath != null
                  ? GoalPeriodDivider(
                      periodType: subGoal.timePeriod.timePeriodType,
                    )
                  : GoalPeriodBanner(
                      periodType: subGoal.timePeriod.timePeriodType,
                      periodStart: subGoal.timePeriod.timeValue,
                      onTap:
                          subGoal.timePeriod.timePeriodType ==
                              TimePeriodType.day
                          ? null
                          : () => GoalDetailRoute(
                              goalId: subGoal.id,
                            ).push<void>(context),
                    ),
              child: GoalHierarchyDropdown(
                goal: subGoal,
                siblingSubGoals: sortedSubGoals,
              ),
            ),
      ],
    );
  }

  // top items need breathing room, nested relies on divider spacing
  Widget _wrapItem({required Widget header, required Widget child}) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [header, child],
    );
    if (_isNested) return content;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: content,
    );
  }

  Widget _buildCustomImageBanner({
    required String imagePath,
    required String label,
    String? subtitle,
    bool locked = false,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.baseRadius),
      child: SizedBox(
        width: double.infinity,
        height: 150,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(imagePath, fit: BoxFit.cover),
            ColoredBox(
              color: Colors.black.withValues(alpha: locked ? 0.65 : 0.5),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AppText.body(
                    label,
                    bigBody: true,
                    boldText: true,
                    fontFamily: AppFontFamily.eightBitDragon,
                    outlineColor: AppColorType.black,
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    AppText.body(
                      subtitle,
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
    );
  }

  // continuous ordinal numbering across parent boundaries, weeks 1-4 then 5-8
  int _computeChildOffsetForChildren(List<PremadeGoal> premadeGoals) {
    if (!_isPremade) return 0;

    final premadeGoalId = goal.premadeGoalId;
    if (premadeGoalId == null) return 0;

    final premadeGoal = premadeGoals.findById(premadeGoalId);
    if (premadeGoal == null) return 0;

    final premadeParentId = premadeGoal.parentPremadeGoal?.id;
    if (premadeParentId == null) return 0;

    final premadeParent = premadeGoals.findById(premadeParentId);
    if (premadeParent == null) return 0;

    final myIndex = premadeParent.subGoals.indexWhere(
      (pg) => pg.id == premadeGoalId,
    );
    if (myIndex <= 0) return 0;

    var offset = 0;
    for (var i = 0; i < myIndex; i++) {
      offset += premadeParent.subGoals[i].subGoals.length;
    }
    return offset;
  }
}
