import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/app/services/date_namer_service.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/presentation/widgets/unit_selector/bloc/habit_units_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/extensions/double_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_design/colors/app_colors.dart';
import 'package:scope_design/constants/app_spacing.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';
import 'package:scope_design/widgets/panels/app_container.dart';
import 'package:scope_design/widgets/text/app_text.dart';

class HabitIntervalCard extends StatelessWidget {
  const HabitIntervalCard({
    required this.interval,
    required this.habitUnit,
    super.key,
  });

  final HabitInterval interval;
  final HabitUnit habitUnit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HabitUnitsBloc, List<HabitUnit>>(
      builder: (context, units) {
        // Find the goal unit by ID
        final goalUnit = units.firstWhere(
          (u) => u.id == interval.goalUnitId,
          orElse: () => habitUnit,
        );

        return AppContainer(
          margin: const EdgeInsets.only(bottom: AppSpacing.smx),
          padding: const EdgeInsets.all(AppSpacing.sm),
          backgroundColor: AppColorType.containerDark,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopRow(context),
              const SizedBox(height: AppSpacing.sm),
              _buildGoalInfo(goalUnit),
              const SizedBox(height: AppSpacing.md),
              _buildIntervalDetails(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTopRow(BuildContext context) {
    final isActive = interval.endDate == null;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        AppText.medium(
          '',
          // Start should be bold and date normal
          textSpan: TextSpan(
            children: [
              const TextSpan(
                text: 'Start: ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              TextSpan(text: interval.startDate.toReadableDate()),
            ],
          ),
          colorType: AppColorType.primary,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: Divider(
            color: Theme.of(context).extension<AppColors>()!.getColor(
              AppColorType.containerDecoration,
            ),
            thickness: 2,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        if (isActive) ...[
          AppContainer(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: AppSpacing.xs,
            ),
            backgroundColor: AppColorType.primaryTransparent,
            customRadius: AppRadius.minimumRadius,
            child: AppText.small(
              'Currently active',
              boldText: true,
              colorType: AppColorType.primary,
            ),
          ),
        ] else ...[
          AppText.medium(
            '',
            textSpan: TextSpan(
              children: [
                const TextSpan(
                  text: 'End: ',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: interval.endDate!.toReadableDate()),
              ],
            ),
            colorType: AppColorType.textLight,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ],
    );
  }

  Widget _buildGoalInfo(HabitUnit goalUnit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const AppIcon(
              icon: Icons.flag,
              size: 16,
              color: AppColorType.textLight,
            ),
            const SizedBox(width: AppSpacing.xs),
            AppText.medium(
              'Interval goal:',
              boldText: true,
              colorType: AppColorType.textLight,
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        AppContainer(
          width: double.infinity,
          customRadius: AppRadius.minimumRadius,
          padding: const EdgeInsets.all(AppSpacing.sm),
          backgroundColor: AppColorType.containerHeader,
          child: AppText.body(
            '${interval.completionGoal.toDisplayStringWithUnit(goalUnit.name, showUnit: true, unitId: interval.goalUnitId)} per ${_getGoalIntervalTypeName()}',
            boldText: true,
          ),
        ),
      ],
    );
  }

  Widget _buildIntervalDetails() {
    return Column(
      children: [
        _buildDetailRow(
          icon: Icons.calendar_today_rounded,
          label: 'Repeat type',
          value: _formatRepeatType(),
        ),
        const SizedBox(height: AppSpacing.sm),
        _buildDetailRow(
          icon: Icons.event_available_rounded,
          label: 'Show on days',
          value: _formatShowDays(),
        ),
      ],
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            AppIcon(icon: icon, size: 16, color: AppColorType.textLight),
            const SizedBox(width: AppSpacing.xs),
            AppText.medium(
              '$label:',
              colorType: AppColorType.textLight,
              boldText: true,
            ),
          ],
        ),
        const SizedBox(width: AppSpacing.md),
        Flexible(
          child: AppText.medium(value, colorType: AppColorType.textLight),
        ),
      ],
    );
  }

  String _getGoalIntervalTypeName() {
    switch (interval.goalIntervalType) {
      case GoalIntervalType.perDay:
        return 'day';
      case GoalIntervalType.perWeek:
        return 'week';
      case GoalIntervalType.perMonth:
        return 'month';
    }
  }

  String _formatRepeatType() {
    if (interval.showHabitIntervalType == ShowHabitIntervalType.daily) {
      return 'Selected days in week';
    }

    return 'Selected days in month';
  }

  String _formatShowDays() {
    return DateNamerService.constructSelectedIntervalTextFromString(
      interval.showHabitIntervalType,
      interval.showHabitOnDays,
    );
  }
}
