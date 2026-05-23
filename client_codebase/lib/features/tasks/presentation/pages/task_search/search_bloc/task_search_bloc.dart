import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/models/task_search_enums.dart';
import 'package:scope/features/tasks/domain/services/task_filter_service.dart';
import 'package:scope/features/tasks/domain/usecases/crud/get_all_tasks_usecase.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

part 'task_search_bloc_event.dart';
part 'task_search_bloc_state.dart';
part 'task_search_bloc.freezed.dart';

EventTransformer<T> _debounceSearch<T>(Duration duration) {
  return (events, mapper) => events.debounceTime(duration).flatMap(mapper);
}

@injectable
class TaskSearchBloc extends Bloc<TaskSearchBlocEvent, TaskSearchBlocState> {
  TaskSearchBloc({
    required GetAllTasksUsecase getAllTasks,
    required SnackBarService snackBarService,
  }) : _getAllTasks = getAllTasks,
       _snackBarService = snackBarService,
       super(const TaskSearchBlocState()) {
    on<TaskSearchBlocEvent>(_onEvent);
    on<_UpdateSearchQueryEvent>(
      _onUpdateSearchQuery,
      transformer: _debounceSearch(const Duration(milliseconds: 300)),
    );
  }
  final GetAllTasksUsecase _getAllTasks;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    TaskSearchBlocEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    await event.map(
      watchTasks: (e) => _onWatchTasks(e, emit),
      // debounced in a dedicated handler
      updateSearchQuery: (_) async {},
      updatePriorityFilter: (e) => _onUpdatePriorityFilter(e, emit),
      updateCompletionFilter: (e) => _onUpdateCompletionFilter(e, emit),
      updateDifficultyFilter: (e) => _onUpdateDifficultyFilter(e, emit),
      changeSortField: (e) => _onChangeSortField(e, emit),
      updateTimePeriodFilter: (e) => _onUpdateTimePeriodFilter(e, emit),
      selectTask: (e) => _onSelectTask(e, emit),
      setCustomFilter: (e) => _onSetCustomFilter(e, emit),
    );
  }

  Future<void> _onWatchTasks(
    _WatchTasksEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    final result = await _getAllTasks(NoParams());

    final tasksStream = result.getOrDefault(Stream<List<Task>>.value([]));

    await emit.forEach(
      tasksStream,
      onData: (tasks) {
        final activeTasks = tasks.where((task) => !task.isDeleted).toList();

        final filteredTasks = _filterAndSortTasks(
          activeTasks,
          state.searchQuery,
          state.priorityFilter,
          state.completionFilter,
          state.difficultyFilter,
          state.timePeriodFilter,
          state.sortField,
          state.customFilter,
        );

        return state.copyWith(
          allTasks: activeTasks,
          filteredTasks: filteredTasks,
          blocStatus: TaskSearchBlocStatus.loaded,
        );
      },
      onError: (_, _) {
        _snackBarService.showSnackBar(
          message: 'Failed to load tasks.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const TaskSearchBlocEvent.watchTasks());
          },
        );
        return state.copyWith(blocStatus: TaskSearchBlocStatus.error);
      },
    );
  }

  Future<void> _onUpdateSearchQuery(
    _UpdateSearchQueryEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    if (state.allTasks.isEmpty &&
        state.blocStatus == TaskSearchBlocStatus.loading) {
      return;
    }

    final filteredTasks = _filterAndSortTasks(
      state.allTasks,
      event.query,
      state.priorityFilter,
      state.completionFilter,
      state.difficultyFilter,
      state.timePeriodFilter,
      state.sortField,
      state.customFilter,
    );

    emit(
      state.copyWith(searchQuery: event.query, filteredTasks: filteredTasks),
    );
  }

  Future<void> _onUpdatePriorityFilter(
    _UpdatePriorityFilterEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    final filteredTasks = _filterAndSortTasks(
      state.allTasks,
      state.searchQuery,
      event.priority,
      state.completionFilter,
      state.difficultyFilter,
      state.timePeriodFilter,
      state.sortField,
      state.customFilter,
    );

    emit(
      state.copyWith(
        priorityFilter: event.priority,
        filteredTasks: filteredTasks,
      ),
    );
  }

  Future<void> _onUpdateCompletionFilter(
    _UpdateCompletionFilterEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    final filteredTasks = _filterAndSortTasks(
      state.allTasks,
      state.searchQuery,
      state.priorityFilter,
      event.filter,
      state.difficultyFilter,
      state.timePeriodFilter,
      state.sortField,
      state.customFilter,
    );

    emit(
      state.copyWith(
        completionFilter: event.filter,
        filteredTasks: filteredTasks,
      ),
    );
  }

  Future<void> _onUpdateDifficultyFilter(
    _UpdateDifficultyFilterEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    final filteredTasks = _filterAndSortTasks(
      state.allTasks,
      state.searchQuery,
      state.priorityFilter,
      state.completionFilter,
      event.difficulty,
      state.timePeriodFilter,
      state.sortField,
      state.customFilter,
    );

    emit(
      state.copyWith(
        difficultyFilter: event.difficulty,
        filteredTasks: filteredTasks,
      ),
    );
  }

  Future<void> _onChangeSortField(
    _ChangeSortFieldEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    final filteredTasks = _filterAndSortTasks(
      state.allTasks,
      state.searchQuery,
      state.priorityFilter,
      state.completionFilter,
      state.difficultyFilter,
      state.timePeriodFilter,
      event.sortField,
      state.customFilter,
    );

    emit(
      state.copyWith(sortField: event.sortField, filteredTasks: filteredTasks),
    );
  }

  Future<void> _onUpdateTimePeriodFilter(
    _UpdateTimePeriodFilterEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    final filteredTasks = _filterAndSortTasks(
      state.allTasks,
      state.searchQuery,
      state.priorityFilter,
      state.completionFilter,
      state.difficultyFilter,
      event.timePeriodType,
      state.sortField,
      state.customFilter,
    );

    emit(
      state.copyWith(
        timePeriodFilter: event.timePeriodType,
        filteredTasks: filteredTasks,
      ),
    );
  }

  Future<void> _onSelectTask(
    _SelectTaskEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    emit(state.copyWith(selectedTaskId: event.taskId));
  }

  Future<void> _onSetCustomFilter(
    _SetCustomFilterEvent event,
    Emitter<TaskSearchBlocState> emit,
  ) async {
    final filteredTasks = _filterAndSortTasks(
      state.allTasks,
      state.searchQuery,
      state.priorityFilter,
      state.completionFilter,
      state.difficultyFilter,
      state.timePeriodFilter,
      state.sortField,
      event.filter,
    );

    emit(
      state.copyWith(customFilter: event.filter, filteredTasks: filteredTasks),
    );
  }

  static final _taskFilterService = TaskFilterService();

  List<Task> _filterAndSortTasks(
    List<Task> tasks,
    String searchQuery,
    TaskPriorityType? priorityFilter,
    TaskCompletionFilter completionFilter,
    int? difficultyFilter,
    TimePeriodType? timePeriodFilter,
    TaskSortField sortField,
    TaskFilterPredicate? customFilter,
  ) {
    return _taskFilterService.filterAndSort(
      tasks: tasks,
      searchQuery: searchQuery,
      priority: priorityFilter,
      completionFilter: completionFilter,
      difficulty: difficultyFilter,
      timePeriodType: timePeriodFilter,
      customFilter: customFilter,
      sortField: sortField,
    );
  }
}
