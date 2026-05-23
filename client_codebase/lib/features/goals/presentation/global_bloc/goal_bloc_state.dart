part of 'goal_bloc.dart';

enum GoalBlocStatus { loading, loaded, error }

@freezed
sealed class GoalBlocState with _$GoalBlocState {
  const factory GoalBlocState({
    @Default([]) List<Goal> allGoals,
    @Default([]) List<PremadeGoal> premadeGoals,
    @Default(GoalBlocStatus.loading) GoalBlocStatus status,
  }) = _GoalBlocState;
}
