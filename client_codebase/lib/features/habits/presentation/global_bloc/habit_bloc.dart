import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_modification_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/update_published_habit_dto.dart';
import 'package:scope_core/scope_core.dart';

part 'habit_bloc.freezed.dart';
part 'habit_bloc_event.dart';
part 'habit_bloc_state.dart';

@singleton
class HabitBloc extends Bloc<HabitBlocEvent, HabitBlocState> {
  HabitBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       super(const HabitBlocState()) {
    on<HabitBlocEvent>(_onEvent);

    // Automatically watch habits when the bloc is initialized
    add(const HabitBlocEvent.watchHabits());
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    HabitBlocEvent event,
    Emitter<HabitBlocState> emit,
  ) async {
    await event.map(
      createHabit: (e) => _onCreateHabit(e, emit),
      updateHabit: (e) => _onUpdateHabit(e, emit),
      updatePublishedHabit: (e) => _onUpdatePublishedHabit(e, emit),
      archivePublishedHabit: (e) => _onArchivePublishedHabit(e, emit),
      watchHabits: (e) => _onWatchHabits(e, emit),
      clearLastCreatedHabitId: (e) => _onClearLastCreatedHabitId(e, emit),
    );
  }

  Future<void> _onWatchHabits(
    _WatchHabitsEvent event,
    Emitter<HabitBlocState> emit,
  ) async {
    emit(state.copyWith(status: GlobalHabitBlocStatus.loading));

    final result = await _habitFacade.getAllHabitsUseCase(NoParams());

    switch (result) {
      case Failure():
        {
          emit(state.copyWith(status: GlobalHabitBlocStatus.error));
        }
      case Success(:final value):
        {
          final habitsStream = value;
          await emit.forEach(
            habitsStream,
            onData: (habits) {
              return state.copyWith(
                habits: habits,
                status: GlobalHabitBlocStatus.loaded,
              );
            },
          );
        }
    }
  }

  Future<void> _onCreateHabit(
    _CreateHabitEvent event,
    Emitter<HabitBlocState> emit,
  ) async {
    final result = await _habitFacade.createHabitUseCase(event.dto);

    switch (result) {
      case Failure():
        {
          _snackBarService.showSnackBar(
            message: 'Failed to create habit',
            type: SnackBarType.error,
            tryAgainCallback: () {
              if (isClosed) return;
              add(HabitBlocEvent.createHabit(event.dto));
            },
          );
        }
      case Success(:final value):
        {
          emit(state.copyWith(lastCreatedHabitId: value));
          _snackBarService.showSnackBar(
            message: 'Habit created successfully',
            type: SnackBarType.success,
          );
        }
    }
  }

  Future<void> _onUpdateHabit(
    _UpdateHabitEvent event,
    Emitter<HabitBlocState> emit,
  ) async {
    final result = await _habitFacade.updateHabitUseCase(event.dto);

    switch (result) {
      case Failure():
        {
          _snackBarService.showSnackBar(
            message: 'Failed to update habit',
            type: SnackBarType.error,
            tryAgainCallback: () {
              if (isClosed) return;
              add(HabitBlocEvent.updateHabit(event.dto));
            },
          );
        }
      case Success():
        {
          _snackBarService.showSnackBar(
            message: 'Habit updated successfully',
            type: SnackBarType.success,
          );
        }
    }
  }

  Future<void> _onUpdatePublishedHabit(
    _UpdatePublishedHabitEvent event,
    Emitter<HabitBlocState> emit,
  ) async {
    final result = await _habitFacade.updatePublishedHabitUseCase(event.dto);

    switch (result) {
      case Failure():
        {
          _snackBarService.showSnackBar(
            message: 'Failed to update published habit',
            type: SnackBarType.error,
            tryAgainCallback: () {
              if (isClosed) return;
              add(HabitBlocEvent.updatePublishedHabit(event.dto));
            },
          );
        }
      case Success():
        {
          _snackBarService.showSnackBar(
            message: 'Published habit updated successfully',
            type: SnackBarType.success,
          );
        }
    }
  }

  Future<void> _onClearLastCreatedHabitId(
    _ClearLastCreatedHabitIdEvent event,
    Emitter<HabitBlocState> emit,
  ) async {
    emit(state.copyWith(lastCreatedHabitId: null));
  }

  Future<void> _onArchivePublishedHabit(
    _ArchivePublishedHabitEvent event,
    Emitter<HabitBlocState> emit,
  ) async {
    final result = await _habitFacade.archivePublishedHabitUseCase(
      event.premadeHabitId,
    );

    switch (result) {
      case Failure():
        {
          _snackBarService.showSnackBar(
            message: 'Failed to unpublish habit',
            type: SnackBarType.error,
            tryAgainCallback: () {
              if (isClosed) return;
              add(HabitBlocEvent.archivePublishedHabit(event.premadeHabitId));
            },
          );
        }
      case Success():
        {
          _snackBarService.showSnackBar(
            message: 'Habit unpublished successfully',
            type: SnackBarType.success,
          );
        }
    }
  }
}
