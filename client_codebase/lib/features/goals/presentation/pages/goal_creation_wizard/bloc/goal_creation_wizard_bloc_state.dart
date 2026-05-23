part of 'goal_creation_wizard_bloc.dart';

enum GoalCreationWizardStatus {
  idle,
  submitting,
  success,
  error,
}

@freezed
sealed class GoalCreationWizardState with _$GoalCreationWizardState {
  const factory GoalCreationWizardState({
    @Default(0) int currentPage,
    @Default(7) int totalPages,

    // Step 1: Goal Idea
    @Default('') String goalName,
    @Default('') String goalDescription,

    // Step 2: Motivation
    @Default('') String motivation,

    // Step 3: Desired Outcome
    @Default('') String desiredOutcome,

    // Step 4: Time Horizon
    @Default(1) int durationCount,
    @Default(TimePeriodType.month) TimePeriodType periodType,
    DateTime? startDate,
    DateTime? deadline,

    // Step 5: Milestones
    @Default([]) List<MilestoneSlot> milestoneSlots,
    @Default(false) bool milestonesGenerated,

    // Step 6: Retrospection Reminders (default: enabled)
    @Default(true) bool weeklyRetrospectionEnabled,
    @Default(true) bool monthlyRetrospectionEnabled,
    @Default(1200) int reflectionReminderMinuteOfDay,
    @Default(false) bool showNotificationDeniedModal,

    // Meta
    @Default(GoalCreationWizardStatus.idle) GoalCreationWizardStatus status,
    String? createdGoalId,
  }) = _GoalCreationWizardState;
}
