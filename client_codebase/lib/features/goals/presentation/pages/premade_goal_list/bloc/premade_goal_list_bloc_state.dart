part of 'premade_goal_list_bloc.dart';

enum PremadeGoalListBlocStatus { loading, loaded, error }

@freezed
sealed class PremadeGoalListBlocState with _$PremadeGoalListBlocState {
  const factory PremadeGoalListBlocState({
    @Default(PremadeGoalListBlocStatus.loading)
    PremadeGoalListBlocStatus blocStatus,
    @Default([]) List<PremadeGoal> premadeGoals,
    @Default([]) List<PremadeGoal> filteredGoals,
    @Default('') String searchQuery,
    @Default({}) Map<String, Goal?> existingGoalsMap,
    GoalCategoryType? selectedCategory,
    PremadeGoalDurationFilter? selectedDuration,
    @Default(PremadeGoalSortField.popularity) PremadeGoalSortField sortField,
    @Default(PremadeGoalSortDirection.descending)
    PremadeGoalSortDirection sortDirection,
  }) = _PremadeGoalListBlocState;
}
