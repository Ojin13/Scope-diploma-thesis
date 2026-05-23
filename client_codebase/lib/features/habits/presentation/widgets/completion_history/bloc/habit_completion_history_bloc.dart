import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:intl/intl.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope/features/habits/domain/services/interval_navigator_service.dart';
import 'package:scope/features/timeline/domain/services/timeline_service.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'habit_completion_history_bloc.freezed.dart';
part 'habit_completion_history_bloc_event.dart';
part 'habit_completion_history_bloc_state.dart';

@injectable
class HabitCompletionHistoryBloc
    extends
        Bloc<HabitCompletionHistoryBlocEvent, HabitCompletionHistoryBlocState> {
  HabitCompletionHistoryBloc({
    required HabitFacade habitFacade,
    required TimelineService timelineService,
    required IntervalNavigatorService intervalNavigatorService,
  }) : _habitFacade = habitFacade,
       _intervalNavigatorService = intervalNavigatorService,
       super(
         HabitCompletionHistoryBlocState(
           selectedDateForMonth: timelineService.currentData.selectedDate,
           selectedDateForYear: timelineService.currentData.selectedDate,
         ),
       ) {
    on<HabitCompletionHistoryBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;
  final IntervalNavigatorService _intervalNavigatorService;

  Future<void> _onEvent(
    HabitCompletionHistoryBlocEvent event,
    Emitter<HabitCompletionHistoryBlocState> emit,
  ) async {
    await event.map(
      initialize: (e) => _onInitialize(e, emit),
      changePeriodType: (e) => _onChangePeriodType(e, emit),
      navigateToPrevious: (e) => _onNavigateToPrevious(e, emit),
      navigateToNext: (e) => _onNavigateToNext(e, emit),
    );
  }

  Future<void> _onInitialize(
    _InitializeEvent event,
    Emitter<HabitCompletionHistoryBlocState> emit,
  ) async {
    final allHabitsResult = await _habitFacade.getAllHabitsUseCase(NoParams());

    switch (allHabitsResult) {
      case Failure():
        emit(
          state.copyWith(blocStatus: HabitCompletionHistoryBlocStatus.error),
        );
        return;

      case Success(:final value):
        // Filter the stream for the specific habit
        final habitStream = value.map((habits) {
          try {
            return habits.firstWhere((habit) => habit.id == event.habitId);
          } on Exception catch (_) {
            return null;
          }
        });

        await emit.forEach(
          habitStream,
          onData: (habit) {
            if (habit == null) {
              return state.copyWith(
                blocStatus: HabitCompletionHistoryBlocStatus.error,
              );
            }

            return _calculateAndUpdateState(habit, state);
          },
          onError: (_, _) {
            return state.copyWith(
              blocStatus: HabitCompletionHistoryBlocStatus.error,
            );
          },
        );
    }
  }

  Future<void> _onChangePeriodType(
    _ChangePeriodTypeEvent event,
    Emitter<HabitCompletionHistoryBlocState> emit,
  ) async {
    emit(state.copyWith(selectedPeriodType: event.periodType));

    // Trigger recalculation by re-initializing
    if (state.habitId != null) {
      add(HabitCompletionHistoryBlocEvent.initialize(state.habitId!));
    }
  }

  Future<void> _onNavigateToPrevious(
    _NavigateToPreviousEvent event,
    Emitter<HabitCompletionHistoryBlocState> emit,
  ) async {
    if (!state.canNavigatePrev || state.habitId == null) return;

    final currentDate = _getSelectedDate(state);
    final newDate = _intervalNavigatorService.getPreviousIntervalDate(
      currentDate,
      state.selectedPeriodType,
    );

    // Update only the date field for the current period type
    switch (state.selectedPeriodType) {
      case TimePeriodType.month:
        emit(state.copyWith(selectedDateForMonth: newDate));
      case TimePeriodType.year:
        emit(state.copyWith(selectedDateForYear: newDate));
      case TimePeriodType.day:
      case TimePeriodType.week:
        throw UnimplementedError(
          'Only month and year are supported for history period types',
        );
    }

    add(HabitCompletionHistoryBlocEvent.initialize(state.habitId!));
  }

  Future<void> _onNavigateToNext(
    _NavigateToNextEvent event,
    Emitter<HabitCompletionHistoryBlocState> emit,
  ) async {
    if (!state.canNavigateNext || state.habitId == null) return;

    final currentDate = _getSelectedDate(state);
    final newDate = _intervalNavigatorService.getNextIntervalDate(
      currentDate,
      state.selectedPeriodType,
    );

    // Update only the date field for the current period type
    switch (state.selectedPeriodType) {
      case TimePeriodType.month:
        emit(state.copyWith(selectedDateForMonth: newDate));
      case TimePeriodType.year:
        emit(state.copyWith(selectedDateForYear: newDate));
      case TimePeriodType.day:
      case TimePeriodType.week:
        throw UnimplementedError(
          'Only month and year are supported for history period types',
        );
    }

    add(HabitCompletionHistoryBlocEvent.initialize(state.habitId!));
  }

  HabitCompletionHistoryBlocState _calculateAndUpdateState(
    Habit habit,
    HabitCompletionHistoryBlocState currentState,
  ) {
    try {
      // Get the selected date for the current period type
      final selectedDate = _getSelectedDate(currentState);

      // Format period label
      final periodLabel = _formatPeriodLabel(
        selectedDate,
        currentState.selectedPeriodType,
      );

      // Determine navigation availability using IntervalNavigatorService
      final canNavigatePrev = _intervalNavigatorService.canGoToPreviousInterval(
        habit,
        currentState.selectedPeriodType,
        selectedDate,
      );

      final canNavigateNext = _intervalNavigatorService.canGoToNextInterval(
        habit,
        currentState.selectedPeriodType,
        selectedDate,
        canGoToFutureIntervals: true,
      );

      // Calculate completion map for the current period
      final completionMap = _calculateCompletionMap(
        habit: habit,
        periodType: currentState.selectedPeriodType,
        selectedDate: selectedDate,
      );

      return currentState.copyWith(
        blocStatus: HabitCompletionHistoryBlocStatus.loaded,
        periodLabel: periodLabel,
        canNavigatePrev: canNavigatePrev,
        canNavigateNext: canNavigateNext,
        habitId: habit.id,
        habit: habit,
        completionMap: completionMap,
      );
    } on Exception catch (e, stackTrace) {
      // Dedupe stream-mapper log: only log on first transition into error.
      if (currentState.blocStatus != HabitCompletionHistoryBlocStatus.error) {
        LoggerService.logError(
          'Failed to calculate completion history state',
          e,
          stackTrace,
        );
      }
      return currentState.copyWith(
        blocStatus: HabitCompletionHistoryBlocStatus.error,
      );
    }
  }

  Map<String, bool> _calculateCompletionMap({
    required Habit habit,
    required TimePeriodType periodType,
    required DateTime selectedDate,
  }) {
    final habitService = HabitService();
    final completionMap = <String, bool>{};

    if (periodType == TimePeriodType.month) {
      // Calculate for all days in the month
      final daysInMonth = DateTime(
        selectedDate.year,
        selectedDate.month + 1,
        0,
      ).day;

      for (var day = 1; day <= daysInMonth; day++) {
        final date = DateTime(selectedDate.year, selectedDate.month, day);
        final dateKey = _getDateKey(date);
        final completionResult = habitService.isHabitCompletedForDay(
          habit: habit,
          date: date,
        );

        final isCompleted = switch (completionResult) {
          Success(:final value) => value,
          Failure() => false,
        };

        completionMap[dateKey] = isCompleted;
      }
    } else if (periodType == TimePeriodType.year) {
      // Calculate for all days in the year
      final yearStart = DateTime(selectedDate.year);
      final nextYearStart = DateTime(selectedDate.year + 1);
      final daysInYear = nextYearStart.difference(yearStart).inDays;

      for (var i = 0; i < daysInYear; i++) {
        final date = yearStart.add(Duration(days: i));
        final dateKey = _getDateKey(date);
        final completionResult = habitService.isHabitCompletedForDay(
          habit: habit,
          date: date,
        );

        final isCompleted = switch (completionResult) {
          Success(:final value) => value,
          Failure() => false,
        };

        completionMap[dateKey] = isCompleted;
      }
    }

    return completionMap;
  }

  String _getDateKey(DateTime date) {
    // Use ISO format (YYYY-MM-DD) as key for consistent date comparison
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  DateTime _getSelectedDate(HabitCompletionHistoryBlocState state) {
    switch (state.selectedPeriodType) {
      case TimePeriodType.month:
        return state.selectedDateForMonth;
      case TimePeriodType.year:
        return state.selectedDateForYear;
      case TimePeriodType.day:
      case TimePeriodType.week:
        throw UnimplementedError(
          'Only month and year are supported for history period types',
        );
    }
  }

  String _formatPeriodLabel(DateTime date, TimePeriodType periodType) {
    switch (periodType) {
      case TimePeriodType.month:
        return DateFormat('MMMM yyyy').format(date);
      case TimePeriodType.year:
        return '${date.year}';
      case TimePeriodType.day:
      case TimePeriodType.week:
        throw UnimplementedError(
          'Only month and year are supported for history period types',
        );
    }
  }
}
