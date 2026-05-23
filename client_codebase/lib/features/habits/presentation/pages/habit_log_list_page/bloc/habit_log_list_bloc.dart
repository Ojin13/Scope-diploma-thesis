import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/usecases/dto/undo_habit_completion_log_deletion_dto.dart';
import 'package:scope_core/scope_core.dart';

part 'habit_log_list_bloc_event.dart';
part 'habit_log_list_bloc_state.dart';
part 'habit_log_list_bloc.freezed.dart';

@injectable
class HabitLogListBloc
    extends Bloc<HabitLogListBlocEvent, HabitLogListBlocState> {
  HabitLogListBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       super(const HabitLogListBlocState()) {
    on<HabitLogListBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    HabitLogListBlocEvent event,
    Emitter<HabitLogListBlocState> emit,
  ) async {
    await event.map(
      watchHabit: (e) => _onWatchHabit(e, emit),
      deleteLog: (e) => _onDeleteLog(e, emit),
      undoLogDeletion: (e) => _onUndoLogDeletion(e, emit),
      changeSortOrder: (e) => _onChangeSortOrder(e, emit),
      updateSearchQuery: (e) => _onUpdateSearchQuery(e, emit),
      resetHabit: (e) => _onResetHabit(e, emit),
    );
  }

  Future<void> _onWatchHabit(
    _WatchHabitEvent event,
    Emitter<HabitLogListBlocState> emit,
  ) async {
    final habitsStreamResult = _habitFacade.getAllHabitsUseCase(NoParams());

    final habitsStream = (await habitsStreamResult).getOrDefault(
      Stream<List<Habit>>.value([]),
    );

    await emit.forEach(
      habitsStream,
      onData: (habits) {
        final habit = habits.where((h) => h.id == event.habitId).firstOrNull;

        if (habit != null) {
          // Check if there are any logs at all (before filtering)
          final hasAnyLogs = habit.completionLogs.isNotEmpty;

          // Filter and sort completion logs
          final processedLogs = _filterAndSortLogs(
            habit.completionLogs,
            state.sortOrder,
            state.searchQuery,
          );

          return state.copyWith(
            habit: habit,
            completionLogs: processedLogs,
            hasAnyLogs: hasAnyLogs,
            blocStatus: HabitLogListBlocStatus.loaded,
          );
        } else {
          return state.copyWith(blocStatus: HabitLogListBlocStatus.error);
        }
      },
      onError: (_, _) {
        _snackBarService.showSnackBar(
          message: 'Failed to load habit completion logs.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(HabitLogListBlocEvent.watchHabit(event.habitId));
          },
        );
        return state.copyWith(blocStatus: HabitLogListBlocStatus.error);
      },
    );
  }

  Future<void> _onDeleteLog(
    _DeleteLogEvent event,
    Emitter<HabitLogListBlocState> emit,
  ) async {
    final result = await _habitFacade.deleteHabitCompletionLogUseCase(
      (logId: event.logId, isBadHabit: state.habit?.isBadHabit ?? false),
    );

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Completion log deleted successfully.',
          type: SnackBarType.success,
          undoCallback: () {
            if (isClosed) return;
            add(
              HabitLogListBlocEvent.undoLogDeletion(
                event.logId,
                isBadHabit: state.habit?.isBadHabit ?? false,
              ),
            );
          },
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete completion log.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(HabitLogListBlocEvent.deleteLog(event.logId));
          },
        );
    }
  }

  Future<void> _onUndoLogDeletion(
    _UndoLogDeletionEvent event,
    Emitter<HabitLogListBlocState> emit,
  ) async {
    final result = await _habitFacade.undoHabitCompletionLogDeletionUseCase(
      UndoHabitCompletionLogDeletionDto(
        logId: event.logId,
        isBadHabit: event.isBadHabit,
      ),
    );

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Completion log restored successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to restore completion log.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(
              HabitLogListBlocEvent.undoLogDeletion(
                event.logId,
                isBadHabit: event.isBadHabit,
              ),
            );
          },
        );
    }
  }

  Future<void> _onChangeSortOrder(
    _ChangeSortOrderEvent event,
    Emitter<HabitLogListBlocState> emit,
  ) async {
    if (state.habit == null) return;

    final processedLogs = _filterAndSortLogs(
      state.habit!.completionLogs,
      event.sortOrder,
      state.searchQuery,
    );
    emit(
      state.copyWith(sortOrder: event.sortOrder, completionLogs: processedLogs),
    );
  }

  Future<void> _onUpdateSearchQuery(
    _UpdateSearchQueryEvent event,
    Emitter<HabitLogListBlocState> emit,
  ) async {
    if (state.habit == null) return;

    final processedLogs = _filterAndSortLogs(
      state.habit!.completionLogs,
      state.sortOrder,
      event.query,
    );
    emit(
      state.copyWith(searchQuery: event.query, completionLogs: processedLogs),
    );
  }

  Future<void> _onResetHabit(
    _ResetHabitEvent event,
    Emitter<HabitLogListBlocState> emit,
  ) async {
    final result = await _habitFacade.resetHabitUseCase(event.habit);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Habit reset successfully. Starting fresh!',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to reset habit.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(HabitLogListBlocEvent.resetHabit(event.habit));
          },
        );
    }
  }

  List<HabitCompletionLog> _filterAndSortLogs(
    List<HabitCompletionLog> logs,
    LogSortOrder sortOrder,
    String searchQuery,
  ) {
    // Filter logs based on search query
    var filteredLogs = logs;
    if (searchQuery.isNotEmpty) {
      filteredLogs = logs.where((log) {
        final note = log.logNote?.toLowerCase() ?? '';
        return note.contains(searchQuery.toLowerCase());
      }).toList();
    }

    // Sort filtered logs
    final sortedLogs = List<HabitCompletionLog>.from(filteredLogs);
    switch (sortOrder) {
      case LogSortOrder.newestFirst:
        sortedLogs.sort((a, b) => b.logTime.compareTo(a.logTime));
      case LogSortOrder.oldestFirst:
        sortedLogs.sort((a, b) => a.logTime.compareTo(b.logTime));
    }
    return sortedLogs;
  }
}
