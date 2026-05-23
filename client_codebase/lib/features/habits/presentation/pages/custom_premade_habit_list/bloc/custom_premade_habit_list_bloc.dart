import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit_search_enums.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/usecases/dto/get_custom_premade_habits_params.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';
import 'package:scope_core/scope_core.dart';

part 'custom_premade_habit_list_bloc_event.dart';
part 'custom_premade_habit_list_bloc_state.dart';
part 'custom_premade_habit_list_bloc.freezed.dart';

@injectable
class CustomPremadeHabitListBloc
    extends
        Bloc<CustomPremadeHabitListBlocEvent, CustomPremadeHabitListBlocState> {
  CustomPremadeHabitListBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       super(const CustomPremadeHabitListBlocState()) {
    on<CustomPremadeHabitListBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    CustomPremadeHabitListBlocEvent event,
    Emitter<CustomPremadeHabitListBlocState> emit,
  ) async {
    await event.map(
      loadCustomPremadeHabits: (e) => _onLoadCustomPremadeHabits(e, emit),
      updateSearchQuery: (e) => _onUpdateSearchQuery(e, emit),
      updateHabitTypeFilter: (e) => _onUpdateHabitTypeFilter(e, emit),
      updateCategoryFilter: (e) => _onUpdateCategoryFilter(e, emit),
      changeSortField: (e) => _onChangeSortField(e, emit),
      refresh: (e) => _onRefresh(e, emit),
    );
  }

  Future<void> _onLoadCustomPremadeHabits(
    _LoadCustomPremadeHabitsEvent event,
    Emitter<CustomPremadeHabitListBlocState> emit,
  ) async {
    emit(state.copyWith(blocStatus: CustomPremadeHabitListBlocStatus.loading));

    final minLoadingDelay = event.forceRefresh
        ? Future<void>.delayed(const Duration(seconds: 1))
        : Future<void>.value();

    final customHabitsResult = _habitFacade.getCustomPremadeHabitsUseCase(
      GetCustomPremadeHabitsParams(forceRefresh: event.forceRefresh),
    );
    final allHabitsResultFuture = _habitFacade.getAllHabitsUseCase(NoParams());

    await Future.wait([
      customHabitsResult,
      allHabitsResultFuture,
      minLoadingDelay,
    ]);

    final customHabitsResultValue = await customHabitsResult;
    final allHabitsResult = await allHabitsResultFuture;

    var allHabits = <Habit>[];
    if (allHabitsResult is Success<Stream<List<Habit>>>) {
      allHabits = await allHabitsResult.value.first;
    }

    switch (customHabitsResultValue) {
      case Success(value: final habits):
        // Create a map of premadeHabitId -> existing Habit for quick lookup
        final existingHabitsMap = <String, Habit?>{};
        for (final customHabit in habits) {
          final existingHabit = allHabits.cast<Habit?>().firstWhere(
            (habit) => habit?.premadeHabitId == customHabit.id,
            orElse: () => null,
          );
          existingHabitsMap[customHabit.id] = existingHabit;
        }

        final filteredHabits = _filterAndSortHabits(
          habits,
          state.searchQuery,
          state.habitTypeFilter,
          state.selectedCategory,
          state.sortField,
        );

        emit(
          state.copyWith(
            customHabits: habits,
            filteredHabits: filteredHabits,
            existingHabitsMap: existingHabitsMap,
            blocStatus: CustomPremadeHabitListBlocStatus.loaded,
          ),
        );

      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to load community habits.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(
              const CustomPremadeHabitListBlocEvent.loadCustomPremadeHabits(),
            );
          },
        );
        emit(
          state.copyWith(blocStatus: CustomPremadeHabitListBlocStatus.error),
        );
    }
  }

  Future<void> _onRefresh(
    _RefreshEvent event,
    Emitter<CustomPremadeHabitListBlocState> emit,
  ) async {
    add(
      const CustomPremadeHabitListBlocEvent.loadCustomPremadeHabits(
        forceRefresh: true,
      ),
    );
  }

  Future<void> _onUpdateSearchQuery(
    _UpdateSearchQueryEvent event,
    Emitter<CustomPremadeHabitListBlocState> emit,
  ) async {
    if (state.customHabits.isEmpty) return;

    final filteredHabits = _filterAndSortHabits(
      state.customHabits,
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
    Emitter<CustomPremadeHabitListBlocState> emit,
  ) async {
    if (state.customHabits.isEmpty) return;

    // Clear category selection when switching type filter
    final filteredHabits = _filterAndSortHabits(
      state.customHabits,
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
    Emitter<CustomPremadeHabitListBlocState> emit,
  ) async {
    if (state.customHabits.isEmpty) return;

    final filteredHabits = _filterAndSortHabits(
      state.customHabits,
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
    Emitter<CustomPremadeHabitListBlocState> emit,
  ) async {
    if (state.customHabits.isEmpty) return;

    final filteredHabits = _filterAndSortHabits(
      state.customHabits,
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

  List<CustomPremadeHabitDto> _filterAndSortHabits(
    List<CustomPremadeHabitDto> habits,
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
        final description = habit.description.toLowerCase();
        return name.contains(query) || description.contains(query);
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
