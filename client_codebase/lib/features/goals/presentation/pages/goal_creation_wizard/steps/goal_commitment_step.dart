import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/goals/presentation/pages/goal_creation_wizard/bloc/goal_creation_wizard_bloc.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_design/scope_design.dart';

class GoalCommitmentStep extends StatelessWidget {
  const GoalCommitmentStep({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GoalCreationWizardBloc, GoalCreationWizardState>(
      builder: (context, state) {
        final activeMilestones = state.milestoneSlots
            .where((slot) => !slot.isRemoved)
            .toList();

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText.heading('Your Quest awaits')
                  .animate()
                  .fade(duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
              const SizedBox(height: AppSpacing.xs),
              AppText.body(
                'Review your goal before starting.',
                colorType: AppColorType.textLight,
              ).animate().fade(delay: 100.ms, duration: 300.ms),
              const SizedBox(height: AppSpacing.lg),

              _SummarySection(
                    label: 'Goal',
                    value: state.goalName,
                  )
                  .animate()
                  .fade(delay: 200.ms, duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
              if (state.goalDescription.isNotEmpty)
                _SummarySection(
                      label: 'Description',
                      value: state.goalDescription,
                    )
                    .animate()
                    .fade(delay: 280.ms, duration: 300.ms)
                    .slideY(begin: 0.1, duration: 300.ms),

              if (state.motivation.isNotEmpty)
                _SummarySection(
                      label: 'Why it matters',
                      value: state.motivation,
                    )
                    .animate()
                    .fade(delay: 360.ms, duration: 300.ms)
                    .slideY(begin: 0.1, duration: 300.ms),

              if (state.desiredOutcome.isNotEmpty)
                _SummarySection(
                      label: 'Desired outcome',
                      value: state.desiredOutcome,
                    )
                    .animate()
                    .fade(delay: 440.ms, duration: 300.ms)
                    .slideY(begin: 0.1, duration: 300.ms),

              _SummarySection(
                    label: 'Duration',
                    value: _formatDuration(state),
                  )
                  .animate()
                  .fade(delay: 520.ms, duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),

              _SummarySection(
                    label: 'Milestones',
                    value:
                        '${activeMilestones.length} milestone'
                        '${activeMilestones.length != 1 ? 's' : ''}',
                  )
                  .animate()
                  .fade(delay: 600.ms, duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),

              _SummarySection(
                    label: 'Reminders',
                    value: _formatReminders(state, context),
                  )
                  .animate()
                  .fade(delay: 680.ms, duration: 300.ms)
                  .slideY(begin: 0.1, duration: 300.ms),
            ],
          ),
        );
      },
    );
  }

  String _formatDuration(GoalCreationWizardState state) {
    final count = state.durationCount;
    final periodLabel = _periodTypeLabel(state.periodType, count);
    final startLabel = _formatStartDate(state);
    return '$count $periodLabel starting $startLabel';
  }

  String _periodTypeLabel(TimePeriodType type, int count) {
    switch (type) {
      case TimePeriodType.week:
        return count == 1 ? 'week' : 'weeks';
      case TimePeriodType.month:
        return count == 1 ? 'month' : 'months';
      case TimePeriodType.year:
        return count == 1 ? 'year' : 'years';
      case TimePeriodType.day:
        return count == 1 ? 'day' : 'days';
    }
  }

  String _formatReminders(
    GoalCreationWizardState state,
    BuildContext context,
  ) {
    final parts = <String>[];
    if (state.weeklyRetrospectionEnabled) {
      parts.add('Weekly');
    }
    if (state.monthlyRetrospectionEnabled) {
      parts.add('Monthly');
    }
    if (parts.isEmpty) {
      return 'No reminders';
    }
    final time = _formatTime(state.reflectionReminderMinuteOfDay, context);
    return '${parts.join(' & ')} at $time';
  }

  String _formatTime(int minuteOfDay, BuildContext context) {
    final hour = minuteOfDay ~/ 60;
    final minute = minuteOfDay % 60;
    return TimeOfDay(hour: hour, minute: minute).format(context);
  }

  String _formatStartDate(GoalCreationWizardState state) {
    if (state.startDate == null) {
      return '';
    }
    final start = state.startDate!;
    switch (state.periodType) {
      case TimePeriodType.week:
        return start.getReadableWeekRange();
      case TimePeriodType.month:
        return '${start.getMonthName()} ${start.year}';
      case TimePeriodType.year:
        return '${start.year}';
      case TimePeriodType.day:
        return start.toReadableDate();
    }
  }
}

class _SummarySection extends StatelessWidget {
  const _SummarySection({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText.small(
            label,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.xxs),
          AppText.body(value),
        ],
      ),
    );
  }
}
