import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope/features/goals/domain/usecases/crud/get_all_goals_usecase.dart';
import 'package:scope/features/goals/domain/usecases/get_premade_goal_habit_connectors_usecase.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit_search_enums.dart';
import 'package:scope/features/habits/domain/usecases/crud/get_all_habits_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_premade_habits.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/scope_core.dart';

part 'premade_habit_list_bloc_event.dart';
part 'premade_habit_list_bloc_state.dart';
part 'premade_habit_list_bloc.freezed.dart';

@injectable
class PremadeHabitListBloc
    extends Bloc<PremadeHabitListBlocEvent, PremadeHabitListBlocState> {
  PremadeHabitListBloc({
    required GetPremadeHabitsUseCase getPremadeHabits,
    required GetAllHabitsUseCase getAllHabits,
    required GetAllGoalsUsecase getAllGoals,
    required GetPremadeGoalHabitConnectorsUseCase getPremadeGoalHabitConnectors,
    required SnackBarService snackBarService,
  }) : _getPremadeHabits = getPremadeHabits,
       _getAllHabits = getAllHabits,
       _getAllGoals = getAllGoals,
       _getPremadeGoalHabitConnectors = getPremadeGoalHabitConnectors,
       _snackBarService = snackBarService,
       super(const PremadeHabitListBlocState()) {
    on<PremadeHabitListBlocEvent>(_onEvent);
  }

  final GetPremadeHabitsUseCase _getPremadeHabits;
  final GetAllHabitsUseCase _getAllHabits;
  final GetAllGoalsUsecase _getAllGoals;
  final GetPremadeGoalHabitConnectorsUseCase _getPremadeGoalHabitConnectors;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    PremadeHabitListBlocEvent event,
    Emitter<PremadeHabitListBlocState> emit,
  ) async {
    await event.map(
      watchPremadeHabits: (e) => _onWatchPremadeHabits(e, emit),
      updateSearchQuery: (e) => _onUpdateSearchQuery(e, emit),
      updateHabitTypeFilter: (e) => _onUpdateHabitTypeFilter(e, emit),
      updateCategoryFilter: (e) => _onUpdateCategoryFilter(e, emit),
      changeSortField: (e) => _onChangeSortField(e, emit),
    );
  }

  Future<void> _onWatchPremadeHabits(
    _WatchPremadeHabitsEvent event,
    Emitter<PremadeHabitListBlocState> emit,
  ) async {
    // Get premade habits stream
    final premadeHabitsStreamResult = await _getPremadeHabits(NoParams());
    final premadeHabitsStream = premadeHabitsStreamResult.getOrDefault(
      Stream<List<PremadeHabit>>.value([]),
    );

    // Get all habits stream
    final allHabitsStreamResult = await _getAllHabits(NoParams());
    final allHabitsStream = allHabitsStreamResult.getOrDefault(
      Stream<List<Habit>>.value([]),
    );

    // Get all goals stream (to determine which premade goals user has adopted)
    final allGoalsStreamResult = await _getAllGoals(NoParams());
    final allGoalsStream = allGoalsStreamResult.getOrDefault(
      Stream<List<Goal>>.value([]),
    );

    // Get premade goal-habit connectors stream
    final connectorsStreamResult = await _getPremadeGoalHabitConnectors(
      NoParams(),
    );
    final connectorsStream = connectorsStreamResult.getOrDefault(
      Stream<List<PremadeGoalHabitConnection>>.value([]),
    );

    // Combine all four streams to reactively update when any changes
    final combinedStream =
        CombineLatestStream.combine4<
          List<PremadeHabit>,
          List<Habit>,
          List<Goal>,
          List<PremadeGoalHabitConnection>,
          ({
            List<PremadeHabit> premadeHabits,
            Map<String, Habit?> existingHabitsMap,
          })
        >(
          premadeHabitsStream,
          allHabitsStream,
          allGoalsStream,
          connectorsStream,
          (premadeHabits, allHabits, allGoals, connectors) {
            // Create a map of premadeHabitId -> Habit for quick lookup
            final existingHabitsMap = <String, Habit?>{};
            for (final premadeHabit in premadeHabits) {
              final existingHabit = allHabits.cast<Habit?>().firstWhere(
                (habit) => habit?.premadeHabitId == premadeHabit.id,
                orElse: () => null,
              );
              existingHabitsMap[premadeHabit.id] = existingHabit;
            }

            // Build set of adopted premade goal IDs
            final adoptedPremadeGoalIds = <String>{
              for (final goal in allGoals)
                if (goal.premadeGoalId != null) goal.premadeGoalId!,
            };

            // Build map: premadeHabitId -> set of premadeGoalIds
            final habitToGoalIds = <String, Set<String>>{};
            for (final connector in connectors) {
              habitToGoalIds
                  .putIfAbsent(connector.premadeHabitId, () => <String>{})
                  .add(connector.premadeGoalId);
            }

            final filteredPremadeHabits = premadeHabits.where((premadeHabit) {
              // Filter out custom premade habits (author != null) without a
              // clone. Goal-linked habits are kept visible so users can add
              // them independently.
              if (premadeHabit.author != null) {
                return existingHabitsMap[premadeHabit.id] != null;
              }

              // Filter out goal-exclusive habits unless user has adopted a
              // connected premade goal
              if (premadeHabit.isGoalExclusive) {
                final connectedGoalIds =
                    habitToGoalIds[premadeHabit.id] ?? <String>{};
                return connectedGoalIds.any(adoptedPremadeGoalIds.contains);
              }

              return true;
            }).toList();

            return (
              premadeHabits: filteredPremadeHabits,
              existingHabitsMap: existingHabitsMap,
            );
          },
        );

    await emit.forEach(
      combinedStream,
      onData: (data) {
        final filteredHabits = _filterAndSortHabits(
          data.premadeHabits,
          state.searchQuery,
          state.habitTypeFilter,
          state.selectedCategory,
          state.sortField,
        );

        return state.copyWith(
          premadeHabits: data.premadeHabits,
          filteredHabits: filteredHabits,
          existingHabitsMap: data.existingHabitsMap,
          blocStatus: PremadeHabitListBlocStatus.loaded,
        );
      },
      onError: (_, _) {
        _snackBarService.showSnackBar(
          message: 'Failed to load premade habits.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const PremadeHabitListBlocEvent.watchPremadeHabits());
          },
        );
        return state.copyWith(blocStatus: PremadeHabitListBlocStatus.error);
      },
    );
  }

  Future<void> _onUpdateSearchQuery(
    _UpdateSearchQueryEvent event,
    Emitter<PremadeHabitListBlocState> emit,
  ) async {
    if (state.premadeHabits.isEmpty) return;

    final filteredHabits = _filterAndSortHabits(
      state.premadeHabits,
      event.query,
      state.habitTypeFilter,
      state.selectedCategory,
      state.sortField,
    );
    emit(
      state.copyWith(searchQuery: event.query, filteredHabits: filteredHabits),
    );
  }

  Future<void> _onUpdateHabitTypeFilter(
    _UpdateHabitTypeFilterEvent event,
    Emitter<PremadeHabitListBlocState> emit,
  ) async {
    if (state.premadeHabits.isEmpty) return;

    // Clear category selection when switching type filter since categories
    // differ between good and bad habits
    final filteredHabits = _filterAndSortHabits(
      state.premadeHabits,
      state.searchQuery,
      event.typeFilter,
      null,
      state.sortField,
    );
    emit(
      state.copyWith(
        habitTypeFilter: event.typeFilter,
        selectedCategory: null,
        filteredHabits: filteredHabits,
      ),
    );
  }

  Future<void> _onUpdateCategoryFilter(
    _UpdateCategoryFilterEvent event,
    Emitter<PremadeHabitListBlocState> emit,
  ) async {
    if (state.premadeHabits.isEmpty) return;

    final filteredHabits = _filterAndSortHabits(
      state.premadeHabits,
      state.searchQuery,
      state.habitTypeFilter,
      event.category,
      state.sortField,
    );
    emit(
      state.copyWith(
        selectedCategory: event.category,
        filteredHabits: filteredHabits,
      ),
    );
  }

  Future<void> _onChangeSortField(
    _ChangeSortFieldEvent event,
    Emitter<PremadeHabitListBlocState> emit,
  ) async {
    if (state.premadeHabits.isEmpty) return;

    final filteredHabits = _filterAndSortHabits(
      state.premadeHabits,
      state.searchQuery,
      state.habitTypeFilter,
      state.selectedCategory,
      event.sortField,
    );
    emit(
      state.copyWith(
        sortField: event.sortField,
        filteredHabits: filteredHabits,
      ),
    );
  }

  List<PremadeHabit> _filterAndSortHabits(
    List<PremadeHabit> habits,
    String searchQuery,
    PremadeHabitTypeFilter typeFilter,
    HabitCategoryType? selectedCategory,
    PremadeHabitSortField sortField,
  ) {
    var filteredHabits = habits.toList();

    // Filter by habit type
    switch (typeFilter) {
      case PremadeHabitTypeFilter.all:
        break;
      case PremadeHabitTypeFilter.goodHabit:
        filteredHabits = filteredHabits
            .where((habit) => !habit.isBadHabit)
            .toList();
      case PremadeHabitTypeFilter.badHabit:
        filteredHabits = filteredHabits
            .where((habit) => habit.isBadHabit)
            .toList();
    }

    // Filter by category
    if (selectedCategory != null) {
      filteredHabits = filteredHabits
          .where((habit) => habit.categoryType == selectedCategory)
          .toList();
    }

    // Filter by search query
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.toLowerCase();
      filteredHabits = filteredHabits.where((habit) {
        final name = habit.name.toLowerCase();
        return name.contains(query);
      }).toList();
    }

    // Sort the filtered habits
    filteredHabits.sort((a, b) {
      switch (sortField) {
        case PremadeHabitSortField.popularity:
          // Most popular first (descending)
          return b.numberOfUsers.compareTo(a.numberOfUsers);
        case PremadeHabitSortField.name:
          return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      }
    });

    return filteredHabits;
  }
}
