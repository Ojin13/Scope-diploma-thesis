import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/domain/models/streak_info.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/services/interval_navigator_service.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope/features/timeline/domain/services/timeline_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/scope_core.dart';

part 'habit_detail_bloc.freezed.dart';
part 'habit_detail_bloc_event.dart';
part 'habit_detail_bloc_state.dart';

@injectable
class HabitDetailBloc extends Bloc<HabitDetailBlocEvent, HabitDetailBlocState> {
  HabitDetailBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
    required TimelineService timelineService,
    required IntervalNavigatorService intervalNavigatorService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       _intervalNavigatorService = intervalNavigatorService,
       super(
         HabitDetailBlocState(
           selectedDate: timelineService.currentData.selectedDate,
         ),
       ) {
    on<HabitDetailBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;
  final IntervalNavigatorService _intervalNavigatorService;

  Future<void> _onEvent(
    HabitDetailBlocEvent event,
    Emitter<HabitDetailBlocState> emit,
  ) async {
    await event.map(
      watchHabit: (e) => _onWatchHabit(e, emit),
      setSelectedDate: (e) => _onSetSelectedDate(e, emit),
      navigateToNextActiveDay: (e) => _onNavigateToNextActiveDay(e, emit),
      navigateToPreviousActiveDay: (e) =>
          _onNavigateToPreviousActiveDay(e, emit),
      calculateTotalCompletions: (e) => _onCalculateTotalCompletions(e, emit),
      calculateCurrentStreak: (e) => _onCalculateCurrentStreak(e, emit),
      calculateLongestStreak: (e) => _onCalculateLongestStreak(e, emit),
    );
  }

  Future<void> _onCalculateTotalCompletions(
    _CalculateTotalCompletionsEvent event,
    Emitter<HabitDetailBlocState> emit,
  ) async {
    final totalCompletionsResult = await _habitFacade
        .getTotalHabitCompletionsUseCase(event.habitId);

    final totalCompletions = totalCompletionsResult.getOrDefault(0);

    emit(state.copyWith(totalCompletions: totalCompletions));
  }

  Future<void> _onCalculateCurrentStreak(
    _CalculateCurrentStreakEvent event,
    Emitter<HabitDetailBlocState> emit,
  ) async {
    final currentStreakResult = await _habitFacade.getCurrentStreakUseCase(
      event.habitWithStatus.habit,
    );

    final currentStreak = currentStreakResult.getOrDefault(0);

    emit(state.copyWith(currentStreak: currentStreak));
  }

  Future<void> _onCalculateLongestStreak(
    _CalculateLongestStreakEvent event,
    Emitter<HabitDetailBlocState> emit,
  ) async {
    final streakService = StreakService();
    final longestStreakResult = event.habitWithStatus.habit.isBadHabit
        ? streakService.getLongestFreeFromBadHabitStreak(
            event.habitWithStatus.habit,
          )
        : streakService.getLongestStreak(event.habitWithStatus.habit);

    final longestStreakInfo = longestStreakResult.getOrDefault(
      StreakInfo.zero(GoalIntervalType.perDay),
    );

    emit(
      state.copyWith(
        longestStreak: longestStreakInfo.count,
        longestStreakIntervalType: longestStreakInfo.intervalType,
      ),
    );
  }

  Future<void> _onSetSelectedDate(
    _SetSelectedDateEvent event,
    Emitter<HabitDetailBlocState> emit,
  ) async {
    emit(state.copyWith(selectedDate: event.newDate));
    add(HabitDetailBlocEvent.watchHabit(event.habitId));
  }

  Future<void> _onNavigateToNextActiveDay(
    _NavigateToNextActiveDayEvent event,
    Emitter<HabitDetailBlocState> emit,
  ) async {
    if (state.habitForDate == null) {
      return;
    }

    final nextActiveDay = _intervalNavigatorService.getNextActiveDay(
      state.habitForDate!.habit,
      state.selectedDate,
    );

    if (nextActiveDay != null) {
      emit(state.copyWith(selectedDate: nextActiveDay));
      add(HabitDetailBlocEvent.watchHabit(event.habitId));
    }
  }

  Future<void> _onNavigateToPreviousActiveDay(
    _NavigateToPreviousActiveDayEvent event,
    Emitter<HabitDetailBlocState> emit,
  ) async {
    if (state.habitForDate == null) {
      return;
    }

    final previousActiveDay = _intervalNavigatorService.getPreviousActiveDay(
      state.habitForDate!.habit,
      state.selectedDate,
    );

    if (previousActiveDay != null) {
      emit(state.copyWith(selectedDate: previousActiveDay));
      add(HabitDetailBlocEvent.watchHabit(event.habitId));
    }
  }

  Future<void> _onWatchHabit(
    _WatchHabitEvent event,
    Emitter<HabitDetailBlocState> emit,
  ) async {
    final capturedDate = state.selectedDate;

    final habitForDayStream = _habitFacade
        .getHabitsForDay(
          capturedDate,
        )
        .getOrDefault(Stream<List<HabitWithStatus>>.value([]));

    final allHabitsStream = (await _habitFacade.getAllHabitsUseCase(
      NoParams(),
    )).getOrDefault(Stream<List<Habit>>.value([]));

    final combinedStream =
        CombineLatestStream.combine2<
          List<HabitWithStatus>,
          List<Habit>,
          ({HabitWithStatus? habitWithStatus, Habit? rawHabit})
        >(habitForDayStream, allHabitsStream, (habitsWithStatus, allHabits) {
          final habitWithStatus = habitsWithStatus
              .where((h) => h.habit.id == event.habitId)
              .firstOrNull;

          final rawHabit = allHabits
              .where((h) => h.id == event.habitId)
              .firstOrNull;

          return (habitWithStatus: habitWithStatus, rawHabit: rawHabit);
        });

    await emit.forEach(
      combinedStream,
      onData: (data) {
        // Safe guard against stale data
        if (state.selectedDate != capturedDate) {
          return state;
        }

        final habitWithStatus = data.habitWithStatus;

        if (habitWithStatus != null) {
          // Check if habit exists on prev and next day using IntervalNavigatorService
          final existsOnPrevDay = _intervalNavigatorService
              .canGoToPreviousInterval(
                habitWithStatus.habit,
                TimePeriodType.day,
                state.selectedDate,
              );

          final existsOnNextDay = _intervalNavigatorService.canGoToNextInterval(
            habitWithStatus.habit,
            TimePeriodType.day,
            state.selectedDate,
            canGoToFutureIntervals: true,
          );

          // Trigger total completions and current streak calculations
          add(HabitDetailBlocEvent.calculateTotalCompletions(event.habitId));
          add(HabitDetailBlocEvent.calculateCurrentStreak(habitWithStatus));
          add(HabitDetailBlocEvent.calculateLongestStreak(habitWithStatus));

          return state.copyWith(
            existsOnPrevDay: existsOnPrevDay,
            existsOnNextDay: existsOnNextDay,
            habitForDate: habitWithStatus,
            blocStatus: HabitDetailBlocStatus.loaded,
          );
        } else if (data.rawHabit != null) {
          // Habit exists but not on this day. Find nearest active day.
          final nearestDate = _findNearestActiveDate(
            data.rawHabit!,
            capturedDate,
          );

          if (nearestDate != null && !nearestDate.isSameDay(capturedDate)) {
            add(
              HabitDetailBlocEvent.setSelectedDate(nearestDate, event.habitId),
            );
            return state.copyWith(blocStatus: HabitDetailBlocStatus.loading);
          } else {
            // Can't find active day or it is same day (loop protection)
            return state.copyWith(blocStatus: HabitDetailBlocStatus.error);
          }
        } else {
          return state.copyWith(blocStatus: HabitDetailBlocStatus.error);
        }
      },
      onError: (_, _) {
        if (state.selectedDate != capturedDate) return state;

        _snackBarService.showSnackBar(
          message: 'Failed to load habits for the selected date.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(HabitDetailBlocEvent.watchHabit(event.habitId));
          },
        );
        return state.copyWith(blocStatus: HabitDetailBlocStatus.error);
      },
    );
  }

  DateTime? _findNearestActiveDate(Habit habit, DateTime fromDate) {
    final prevDate = _intervalNavigatorService.getPreviousActiveDay(
      habit,
      fromDate,
    );
    final nextDate = _intervalNavigatorService.getNextActiveDay(
      habit,
      fromDate,
    );

    if (prevDate == null) return nextDate;
    if (nextDate == null) return prevDate;

    final prevDiff = fromDate.difference(prevDate).abs();
    final nextDiff = fromDate.difference(nextDate).abs();

    return prevDiff < nextDiff ? prevDate : nextDate;
  }
}
