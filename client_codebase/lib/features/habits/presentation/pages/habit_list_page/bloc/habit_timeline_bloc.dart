import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_status.dart';
import 'package:scope/features/habits/domain/models/habit_with_status.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/services/habit_service.dart';
import 'package:scope/features/timeline/domain/models/timeline_data.dart';
import 'package:scope/features/timeline/domain/services/timeline_service.dart';
import 'package:scope_core/scope_core.dart';

part 'habit_timeline_bloc.freezed.dart';
part 'habit_timeline_bloc_event.dart';
part 'habit_timeline_bloc_state.dart';

@singleton
class HabitTimelineBloc
    extends Bloc<HabitTimelineBlocEvent, HabitTimelineBlocState> {
  HabitTimelineBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
    required TimelineService timelineService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       _timelineService = timelineService,
       super(const HabitTimelineBlocState()) {
    on<HabitTimelineBlocEvent>(_onEvent);

    // Automatically initialize when the bloc is created
    add(const HabitTimelineBlocEvent.watchHabits());
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;
  final TimelineService _timelineService;

  Future<void> _onEvent(
    HabitTimelineBlocEvent event,
    Emitter<HabitTimelineBlocState> emit,
  ) async {
    await event.map(
      watchHabits: (e) => _onWatchHabits(e, emit),
      searchHabits: (e) => _onSearchHabits(e, emit),
    );
  }

  // refetches and refilters on habit change or date change
  Future<void> _onWatchHabits(
    _WatchHabitsEvent event,
    Emitter<HabitTimelineBlocState> emit,
  ) async {
    final timelineStream = _timelineService.timelineStream;
    final allHabitsStream = (await _habitFacade.getAllHabitsUseCase(
      NoParams(),
    )).getOrDefault(Stream<List<Habit>>.value([]));

    final combinedStream =
        CombineLatestStream.combine2<
              TimelineData,
              List<Habit>,
              Stream<HabitTimelineBlocState>
            >(timelineStream, allHabitsStream, (timeline, habits) {
              // 1. Handle Search Scenario
              if (state.searchQuery.isNotEmpty) {
                final searchResults = _performSearch(
                  habits: habits,
                  query: state.searchQuery,
                  date: timeline.selectedDate,
                );
                return Stream.value(
                  state.copyWith(
                    allHabits: habits,
                    searchResults: searchResults,
                    blocStatus: HabitTimelineBlocStatus.loaded,
                  ),
                );
              }

              // 2. Handle Normal Timeline Scenario
              final habitsForDayResult = _habitFacade.getHabitsForDay(
                timeline.selectedDate,
              );

              switch (habitsForDayResult) {
                case Failure():
                  return Stream.value(
                    state.copyWith(
                      allHabits: habits,
                      habitsForDate: [],
                      searchResults: [],
                      searchQuery: '',
                      blocStatus: HabitTimelineBlocStatus.loaded,
                    ),
                  );
                case Success(:final value):
                  return value.map(
                    (habitsForDate) => state.copyWith(
                      allHabits: habits,
                      habitsForDate: habitsForDate,
                      searchResults: [],
                      searchQuery: '',
                      blocStatus: HabitTimelineBlocStatus.loaded,
                    ),
                  );
              }
            })
            .switchMap((stream) => stream);

    await emit.forEach(
      combinedStream,
      onData: (newState) => newState,
      onError: (_, _) {
        _snackBarService.showSnackBar(
          message: 'Failed to load habits for the selected date.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const HabitTimelineBlocEvent.watchHabits());
          },
        );
        return state.copyWith(blocStatus: HabitTimelineBlocStatus.error);
      },
    );
  }

  Future<void> _onSearchHabits(
    _SearchHabitsEvent event,
    Emitter<HabitTimelineBlocState> emit,
  ) async {
    // If query is empty, clear search results
    if (event.query.isEmpty) {
      emit(state.copyWith(searchQuery: '', searchResults: []));
      return;
    }

    if (state.allHabits.isEmpty) return;

    // Get the current selected date from timeline
    final timelineData = await _timelineService.timelineStream.first;

    final searchResults = _performSearch(
      habits: state.allHabits,
      query: event.query,
      date: timelineData.selectedDate,
    );

    emit(
      state.copyWith(
        searchQuery: event.query,
        searchResults: searchResults,
        blocStatus: HabitTimelineBlocStatus.loaded,
      ),
    );
  }

  List<HabitWithStatus> _performSearch({
    required List<Habit> habits,
    required String query,
    required DateTime date,
  }) {
    final lowerQuery = query.toLowerCase();
    final matchingHabits = habits
        .where((habit) => habit.name.toLowerCase().contains(lowerQuery))
        .toList();

    final results = <HabitWithStatus>[];
    final habitService = HabitService();

    for (final habit in matchingHabits) {
      final statusResult = habitService.getHabitStatusForDay(
        habit: habit,
        date: date,
      );

      if (statusResult is Success<HabitStatus>) {
        results.add(
          HabitWithStatus(habit: habit, habitStatus: statusResult.value),
        );
      }
    }
    return results;
  }
}
