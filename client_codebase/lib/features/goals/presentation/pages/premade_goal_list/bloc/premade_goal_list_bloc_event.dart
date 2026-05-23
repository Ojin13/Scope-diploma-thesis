part of 'premade_goal_list_bloc.dart';

@freezed
sealed class PremadeGoalListBlocEvent with _$PremadeGoalListBlocEvent {
  const factory PremadeGoalListBlocEvent.watchPremadeGoals() =
      _WatchPremadeGoals;
  const factory PremadeGoalListBlocEvent.updateSearchQuery(String query) =
      _UpdateSearchQuery;
  const factory PremadeGoalListBlocEvent.updateCategoryFilter(
    GoalCategoryType? category,
  ) = _UpdateCategoryFilter;
  const factory PremadeGoalListBlocEvent.updateDurationFilter(
    PremadeGoalDurationFilter? duration,
  ) = _UpdateDurationFilter;
  const factory PremadeGoalListBlocEvent.changeSortField(
    PremadeGoalSortField sortField,
  ) = _ChangeSortField;
  const factory PremadeGoalListBlocEvent.toggleSortDirection() =
      _ToggleSortDirection;
}
