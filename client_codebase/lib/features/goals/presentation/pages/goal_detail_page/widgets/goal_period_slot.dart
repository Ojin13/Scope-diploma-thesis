import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/dto/create_period_sub_goal_dto.dart';
import 'package:scope/features/goals/presentation/global_bloc/goal_bloc.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_dropdown_title.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_hierarchy_dropdown.dart';
import 'package:scope/features/goals/presentation/pages/goal_detail_page/widgets/goal_period_banner.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class GoalPeriodSlot extends StatefulWidget {
  const GoalPeriodSlot({
    required this.periodStart,
    required this.periodType,
    required this.parentGoal,
    required this.siblingSubGoals,
    super.key,
    this.existingSubGoal,
  });

  final DateTime periodStart;
  final TimePeriodType periodType;
  final Goal parentGoal;
  final Goal? existingSubGoal;
  final List<Goal> siblingSubGoals;

  @override
  State<GoalPeriodSlot> createState() => _GoalPeriodSlotState();
}

class _GoalPeriodSlotState extends State<GoalPeriodSlot> {
  // set after the user creates the goal so the new dropdown opens expanded
  bool _pendingAutoExpand = false;

  @override
  Widget build(BuildContext context) {
    final hasGoal = widget.existingSubGoal != null;
    final hasCustomImage = widget.existingSubGoal?.imagePath != null;
    final isDay = widget.periodType == TimePeriodType.day;
    final banner = hasCustomImage
        ? null
        : GoalPeriodBanner(
            periodType: widget.periodType,
            periodStart: widget.periodStart,
            subtitle: hasGoal ? null : 'No plan',
            cloudy: !hasGoal,
            onTap: hasGoal && !isDay
                ? () => GoalDetailRoute(
                    goalId: widget.existingSubGoal!.id,
                  ).push<void>(context)
                : null,
          );

    if (widget.existingSubGoal != null) {
      final shouldAutoExpand = _pendingAutoExpand;
      if (_pendingAutoExpand) {
        _pendingAutoExpand = false;
      }

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          children: [
            if (banner != null) banner,
            GoalHierarchyDropdown(
              goal: widget.existingSubGoal!,
              siblingSubGoals: widget.siblingSubGoals,
              initiallyExpanded: shouldAutoExpand,
            ),
          ],
        ),
      );
    }

    final periodLabel = _buildPeriodLabel();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Column(
        children: [
          if (banner != null) banner,
          AppDropdown(
            customTitleWidget: GoalDropdownTitle(
              primaryText: periodLabel,
              isPlaceholder: true,
              subtitleText: 'No plan',
            ),
            initiallyExpanded: false,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
                child: AppButton.largePrimary(
                  text: 'Start planning $periodLabel',
                  icon: Icons.add_rounded,
                  fullWidth: true,
                  onPressed: _createSubGoal,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _createSubGoal() {
    setState(() => _pendingAutoExpand = true);
    context.read<GoalBloc>().add(
      GoalBlocEvent.createPeriodSubGoal(
        CreatePeriodSubGoalDto(
          parentGoalId: widget.parentGoal.id,
          periodType: widget.periodType,
          periodStart: widget.periodStart,
        ),
      ),
    );
  }

  String _buildPeriodLabel() {
    return switch (widget.periodType) {
      TimePeriodType.year => '${widget.periodStart.year}',
      TimePeriodType.month =>
        '${widget.periodStart.getMonthName()} ${widget.periodStart.year}',
      TimePeriodType.week =>
        'Week ${widget.periodStart.getWeekNumber()} of ${widget.periodStart.year}',
      TimePeriodType.day => widget.periodStart.getDayName(),
    };
  }
}
