import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_filter_enums.dart';
import 'package:scope/features/goals/domain/services/goal_facade.dart';
import 'package:scope/features/goals/domain/services/premade_goal_filter_service.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/scope_core.dart';

part 'premade_goal_list_bloc.freezed.dart';
part 'premade_goal_list_bloc_event.dart';
part 'premade_goal_list_bloc_state.dart';

@injectable
class PremadeGoalListBloc
    extends Bloc<PremadeGoalListBlocEvent, PremadeGoalListBlocState> {
  PremadeGoalListBloc(this._goalFacade, this._snackBarService)
    : super(const PremadeGoalListBlocState()) {
    on<PremadeGoalListBlocEvent>(_onEvent);
  }

  final GoalFacade _goalFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    PremadeGoalListBlocEvent event,
    Emitter<PremadeGoalListBlocState> emit,
  ) async {
    switch (event) {
      case _WatchPremadeGoals():
        await _onWatchPremadeGoals(emit);
      case _UpdateSearchQuery(:final query):
        _onUpdateSearchQuery(query, emit);
      case _UpdateCategoryFilter(:final category):
        _onUpdateCategoryFilter(category, emit);
      case _UpdateDurationFilter(:final duration):
        _onUpdateDurationFilter(duration, emit);
      case _ChangeSortField(:final sortField):
        _onChangeSortField(sortField, emit);
      case _ToggleSortDirection():
        _onToggleSortDirection(emit);
    }
  }

  Future<void> _onWatchPremadeGoals(
    Emitter<PremadeGoalListBlocState> emit,
  ) async {
    // Get premade goals stream
    final premadeGoalsResult = await _goalFacade.getPremadeGoalsUseCase.call(
      NoParams(),
    );

    if (premadeGoalsResult is Failure) {
      emit(
        state.copyWith(blocStatus: PremadeGoalListBlocStatus.error),
      );
      _snackBarService.showSnackBar(
        message: 'Failed to load premade goals. Please try again.',
        type: SnackBarType.error,
      );
      return;
    }

    final premadeGoalsStream = premadeGoalsResult.getValue()!;

    // Get all user goals stream
    final allGoalsResult = await _goalFacade.getAllGoalsUsecase.call(
      NoParams(),
    );
    final allGoalsStream = allGoalsResult.getOrDefault(
      Stream<List<Goal>>.value([]),
    );

    // Combine both streams to reactively update when either changes
    final combinedStream =
        CombineLatestStream.combine2<
          List<PremadeGoal>,
          List<Goal>,
          ({
            List<PremadeGoal> premadeGoals,
            Map<String, Goal?> existingGoalsMap,
          })
        >(premadeGoalsStream, allGoalsStream, (premadeGoals, allGoals) {
          // Create a map of premadeGoalId -> Goal for quick lookup
          final existingGoalsMap = <String, Goal?>{};
          for (final premadeGoal in premadeGoals) {
            final existingGoal = allGoals.cast<Goal?>().firstWhere(
              (goal) => goal?.premadeGoalId == premadeGoal.id,
              orElse: () => null,
            );
            existingGoalsMap[premadeGoal.id] = existingGoal;
          }

          return (
            premadeGoals: premadeGoals,
            existingGoalsMap: existingGoalsMap,
          );
        });

    await emit.forEach(
      combinedStream,
      onData: (data) {
        final filtered = _filterAndSortGoals(
          premadeGoals: data.premadeGoals,
          searchQuery: state.searchQuery,
          selectedCategory: state.selectedCategory,
          selectedDuration: state.selectedDuration,
          sortField: state.sortField,
          sortDirection: state.sortDirection,
        );

        return state.copyWith(
          blocStatus: PremadeGoalListBlocStatus.loaded,
          premadeGoals: data.premadeGoals,
          filteredGoals: filtered,
          existingGoalsMap: data.existingGoalsMap,
        );
      },
    );
  }

  void _onUpdateSearchQuery(
    String query,
    Emitter<PremadeGoalListBlocState> emit,
  ) {
    final filtered = _filterAndSortGoals(
      premadeGoals: state.premadeGoals,
      searchQuery: query,
      selectedCategory: state.selectedCategory,
      selectedDuration: state.selectedDuration,
      sortField: state.sortField,
      sortDirection: state.sortDirection,
    );
    emit(
      state.copyWith(searchQuery: query, filteredGoals: filtered),
    );
  }

  void _onUpdateCategoryFilter(
    GoalCategoryType? category,
    Emitter<PremadeGoalListBlocState> emit,
  ) {
    final filtered = _filterAndSortGoals(
      premadeGoals: state.premadeGoals,
      searchQuery: state.searchQuery,
      selectedCategory: category,
      selectedDuration: state.selectedDuration,
      sortField: state.sortField,
      sortDirection: state.sortDirection,
    );
    emit(
      state.copyWith(selectedCategory: category, filteredGoals: filtered),
    );
  }

  void _onUpdateDurationFilter(
    PremadeGoalDurationFilter? duration,
    Emitter<PremadeGoalListBlocState> emit,
  ) {
    final filtered = _filterAndSortGoals(
      premadeGoals: state.premadeGoals,
      searchQuery: state.searchQuery,
      selectedCategory: state.selectedCategory,
      selectedDuration: duration,
      sortField: state.sortField,
      sortDirection: state.sortDirection,
    );
    emit(
      state.copyWith(selectedDuration: duration, filteredGoals: filtered),
    );
  }

  void _onChangeSortField(
    PremadeGoalSortField sortField,
    Emitter<PremadeGoalListBlocState> emit,
  ) {
    final filtered = _filterAndSortGoals(
      premadeGoals: state.premadeGoals,
      searchQuery: state.searchQuery,
      selectedCategory: state.selectedCategory,
      selectedDuration: state.selectedDuration,
      sortField: sortField,
      sortDirection: state.sortDirection,
    );
    emit(
      state.copyWith(sortField: sortField, filteredGoals: filtered),
    );
  }

  void _onToggleSortDirection(
    Emitter<PremadeGoalListBlocState> emit,
  ) {
    final newDirection =
        state.sortDirection == PremadeGoalSortDirection.ascending
        ? PremadeGoalSortDirection.descending
        : PremadeGoalSortDirection.ascending;
    final filtered = _filterAndSortGoals(
      premadeGoals: state.premadeGoals,
      searchQuery: state.searchQuery,
      selectedCategory: state.selectedCategory,
      selectedDuration: state.selectedDuration,
      sortField: state.sortField,
      sortDirection: newDirection,
    );
    emit(
      state.copyWith(sortDirection: newDirection, filteredGoals: filtered),
    );
  }

  List<PremadeGoal> _filterAndSortGoals({
    required List<PremadeGoal> premadeGoals,
    required String searchQuery,
    required GoalCategoryType? selectedCategory,
    required PremadeGoalDurationFilter? selectedDuration,
    required PremadeGoalSortField sortField,
    required PremadeGoalSortDirection sortDirection,
  }) {
    return PremadeGoalFilterService.filterAndSort(
      goals: premadeGoals,
      searchQuery: searchQuery,
      category: selectedCategory,
      duration: selectedDuration,
      sortField: sortField,
      sortDirection: sortDirection,
    );
  }
}
