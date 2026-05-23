part of 'premade_goal_detail_bloc.dart';

enum PremadeGoalDetailBlocStatus { initial, loading, loaded, cloning, error }

@freezed
sealed class PremadeGoalDetailBlocState with _$PremadeGoalDetailBlocState {
  const factory PremadeGoalDetailBlocState({
    @Default(PremadeGoalDetailBlocStatus.initial)
    PremadeGoalDetailBlocStatus status,
    PremadeGoal? premadeGoal,
    Goal? existingGoal,
    String? createdGoalId,
  }) = _PremadeGoalDetailBlocState;
}
