part of 'goal_bloc.dart';

@freezed
sealed class GoalBlocEvent with _$GoalBlocEvent {
  const factory GoalBlocEvent.watchGoals() = _WatchGoalsEvent;

  const factory GoalBlocEvent.watchPremadeGoals() = _WatchPremadeGoalsEvent;

  const factory GoalBlocEvent.createGoal(GoalCreationDto dto) =
      _CreateGoalEvent;

  const factory GoalBlocEvent.updateGoal(GoalUpdateDto dto) = _UpdateGoalEvent;

  const factory GoalBlocEvent.deleteGoal(DeleteGoalDto dto) = _DeleteGoalEvent;

  const factory GoalBlocEvent.triggerGoalCompletion(GoalCompletionDto dto) =
      _TriggerGoalCompletionEvent;

  const factory GoalBlocEvent.linkTaskToGoal(LinkTaskToGoalDto dto) =
      _LinkTaskToGoalEvent;

  const factory GoalBlocEvent.unlinkTaskFromGoal(LinkTaskToGoalDto dto) =
      _UnlinkTaskFromGoalEvent;

  const factory GoalBlocEvent.activateLinkedHabit(
    ActivateGoalLinkedHabitDto dto,
  ) = _ActivateLinkedHabitEvent;

  const factory GoalBlocEvent.autoUnlockSubGoals() = _AutoUnlockSubGoalsEvent;

  const factory GoalBlocEvent.unlockSubGoalEarly(
    UnlockSubGoalEarlyDto dto,
  ) = _UnlockSubGoalEarlyEvent;

  const factory GoalBlocEvent.completeInfocard(String infocardId) =
      _CompleteInfocardEvent;

  const factory GoalBlocEvent.addGoalPeriod(AddGoalPeriodDto dto) =
      _AddGoalPeriodEvent;

  const factory GoalBlocEvent.createPeriodSubGoal(
    CreatePeriodSubGoalDto dto,
  ) = _CreatePeriodSubGoalEvent;

  const factory GoalBlocEvent.updateGoalSettings(
    GoalSettingsUpdateDto dto,
  ) = _UpdateGoalSettingsEvent;
}
