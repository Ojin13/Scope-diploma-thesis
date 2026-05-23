import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope_core/scope_core.dart';

part 'habit_interval_list_bloc_event.dart';
part 'habit_interval_list_bloc_state.dart';
part 'habit_interval_list_bloc.freezed.dart';

@injectable
class HabitIntervalListBloc
    extends Bloc<HabitIntervalListBlocEvent, HabitIntervalListBlocState> {
  HabitIntervalListBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       super(const HabitIntervalListBlocState()) {
    on<HabitIntervalListBlocEvent>(_onEvent);
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    HabitIntervalListBlocEvent event,
    Emitter<HabitIntervalListBlocState> emit,
  ) async {
    await event.map(watchHabit: (e) => _onWatchHabit(e, emit));
  }

  Future<void> _onWatchHabit(
    _WatchHabitEvent event,
    Emitter<HabitIntervalListBlocState> emit,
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
          // Get sorted intervals (newest to oldest)
          final sortedIntervals = habit.getSortedIntervals();

          return state.copyWith(
            habit: habit,
            intervals: sortedIntervals,
            blocStatus: HabitIntervalListBlocStatus.loaded,
          );
        } else {
          return state.copyWith(blocStatus: HabitIntervalListBlocStatus.error);
        }
      },
      onError: (_, _) {
        _snackBarService.showSnackBar(
          message: 'Failed to load habit intervals.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(HabitIntervalListBlocEvent.watchHabit(event.habitId));
          },
        );
        return state.copyWith(blocStatus: HabitIntervalListBlocStatus.error);
      },
    );
  }
}
