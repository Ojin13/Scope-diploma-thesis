part of 'premade_goal_detail_bloc.dart';

@freezed
sealed class PremadeGoalDetailBlocEvent with _$PremadeGoalDetailBlocEvent {
  const factory PremadeGoalDetailBlocEvent.loadPremadeGoal(
    String premadeGoalId,
  ) = _LoadPremadeGoal;
  const factory PremadeGoalDetailBlocEvent.cloneGoal(
    ClonePremadeGoalDto dto,
  ) = _CloneGoal;
}
