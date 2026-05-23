part of 'goal_creation_wizard_bloc.dart';

@freezed
sealed class GoalCreationWizardEvent with _$GoalCreationWizardEvent {
  const factory GoalCreationWizardEvent.nextPage() = _NextPageEvent;

  const factory GoalCreationWizardEvent.previousPage() = _PreviousPageEvent;

  const factory GoalCreationWizardEvent.updateGoalIdea({
    required String name,
    required String description,
  }) = _UpdateGoalIdeaEvent;

  const factory GoalCreationWizardEvent.updateMotivation(String motivation) =
      _UpdateMotivationEvent;

  const factory GoalCreationWizardEvent.updateDesiredOutcome(
    String desiredOutcome,
  ) = _UpdateDesiredOutcomeEvent;

  // also triggers milestone regeneration
  const factory GoalCreationWizardEvent.updateTimeHorizon({
    required int durationCount,
    required TimePeriodType periodType,
    required DateTime startDate,
  }) = _UpdateTimeHorizonEvent;

  const factory GoalCreationWizardEvent.updateMilestoneName({
    required int index,
    required String name,
  }) = _UpdateMilestoneNameEvent;

  const factory GoalCreationWizardEvent.updateMilestoneDescription({
    required int index,
    required String description,
  }) = _UpdateMilestoneDescriptionEvent;

  const factory GoalCreationWizardEvent.removeMilestone(int index) =
      _RemoveMilestoneEvent;

  const factory GoalCreationWizardEvent.restoreMilestone(int index) =
      _RestoreMilestoneEvent;

  const factory GoalCreationWizardEvent.toggleWeeklyRetrospection({
    required bool enabled,
  }) = _ToggleWeeklyRetrospectionEvent;

  const factory GoalCreationWizardEvent.toggleMonthlyRetrospection({
    required bool enabled,
  }) = _ToggleMonthlyRetrospectionEvent;

  const factory GoalCreationWizardEvent.updateReminderTime({
    required int minuteOfDay,
  }) = _UpdateReminderTimeEvent;

  const factory GoalCreationWizardEvent.clearNotificationDeniedModal() =
      _ClearNotificationDeniedModalEvent;

  const factory GoalCreationWizardEvent.submitGoal() = _SubmitGoalEvent;
}
