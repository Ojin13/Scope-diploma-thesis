import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';

class GoalWizardSubmissionDto {
  GoalWizardSubmissionDto({
    required this.goalName,
    required this.goalDescription,
    required this.periodType,
    required this.durationCount,
    required this.startDate,
    required this.deadline,
    required this.milestones,
    this.motivation,
    this.desiredOutcome,
    this.weeklyRetrospectionEnabled = false,
    this.monthlyRetrospectionEnabled = false,
    this.reflectionReminderMinuteOfDay,
  });

  final String goalName;
  final String goalDescription;
  final String? motivation;
  final String? desiredOutcome;
  final TimePeriodType periodType;
  final int durationCount;
  final DateTime startDate;
  final DateTime deadline;
  final List<MilestoneSubmissionDto> milestones;
  final bool weeklyRetrospectionEnabled;
  final bool monthlyRetrospectionEnabled;
  final int? reflectionReminderMinuteOfDay;
}

class MilestoneSubmissionDto {
  MilestoneSubmissionDto({
    required this.name,
    required this.description,
    required this.periodType,
    required this.periodStart,
    required this.sortOrder,
  });

  final String name;
  final String description;
  final TimePeriodType periodType;
  final DateTime periodStart;
  final int sortOrder;
}
