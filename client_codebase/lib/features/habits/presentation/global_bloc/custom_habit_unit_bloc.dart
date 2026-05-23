import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_unit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_unit_update_dto.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/scope_core.dart';

part 'custom_habit_unit_bloc_event.dart';
part 'custom_habit_unit_bloc_state.dart';
part 'custom_habit_unit_bloc.freezed.dart';

@singleton
class CustomHabitUnitBloc
    extends Bloc<CustomHabitUnitBlocEvent, CustomHabitUnitBlocState> {
  CustomHabitUnitBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       super(const CustomHabitUnitBlocState()) {
    on<CustomHabitUnitBlocEvent>(_onEvent);

    // Automatically watch all custom units when the bloc is initialized
    add(const CustomHabitUnitBlocEvent.watchCustomUnits());
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    CustomHabitUnitBlocEvent event,
    Emitter<CustomHabitUnitBlocState> emit,
  ) async {
    await event.map(
      watchCustomUnits: (e) => _onWatchCustomUnits(e, emit),
      watchHabitsUsingUnit: (e) => _onWatchHabitsUsingUnit(e, emit),
      createHabitUnit: (e) => _onCreateHabitUnit(e, emit),
      updateHabitUnit: (e) => _onUpdateHabitUnit(e, emit),
      deleteHabitUnit: (e) => _onDeleteHabitUnit(e, emit),
      undoHabitUnitDeletion: (e) => _onUndoHabitUnitDeletion(e, emit),
    );
  }

  Future<void> _onWatchCustomUnits(
    _WatchCustomUnitsEvent event,
    Emitter<CustomHabitUnitBlocState> emit,
  ) async {
    final unitsResult = await _habitFacade.getAllHabitUnitsUseCase(NoParams());

    switch (unitsResult) {
      case Success(:final value):
        final unitsStream = value;
        await emit.forEach(
          unitsStream,
          onData: (units) {
            // Keep only custom units that are not premade and not archived
            final customUnits = units
                .where(
                  (unit) =>
                      unit.unitType == UnitType.custom &&
                      !unit.isGlobal &&
                      !unit.isClonedFromPremade &&
                      !unit.isArchived,
                )
                .toList();

            return state.copyWith(customUnits: customUnits);
          },
        );
      case Failure():
        // If we can't get units, just emit empty list
        emit(state.copyWith(customUnits: []));
    }
  }

  Future<void> _onWatchHabitsUsingUnit(
    _WatchHabitsUsingUnitEvent event,
    Emitter<CustomHabitUnitBlocState> emit,
  ) async {
    final habitsResult = await _habitFacade.getAllHabitsUseCase(NoParams());

    switch (habitsResult) {
      case Success(:final value):
        final habitsStream = value;
        await emit.forEach(
          habitsStream,
          onData: (habits) {
            final habitsUsingUnit = habits
                .where((habit) {
                  // Check if habit's current unit matches
                  if (habit.habitUnit.id == event.unitId) {
                    return true;
                  }

                  // Check if current interval uses this unit
                  final currentInterval = habit.getCurrentInterval();
                  if (currentInterval != null) {
                    if (currentInterval.habitUnitId == event.unitId ||
                        currentInterval.goalUnitId == event.unitId) {
                      return true;
                    }
                  }

                  return false;
                })
                .map((habit) => habit.name)
                .toList();

            return state.copyWith(
              habitsUsingSelectedCustomUnit: habitsUsingUnit,
            );
          },
        );
      case Failure():
        // If we can't get habits, just emit empty list
        emit(state.copyWith(habitsUsingSelectedCustomUnit: []));
    }
  }

  Future<void> _onCreateHabitUnit(
    _CreateHabitUnitEvent event,
    Emitter<CustomHabitUnitBlocState> emit,
  ) async {
    final result = await _habitFacade.createHabitUnitUseCase(event.dto);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Custom unit created successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to create custom unit. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(CustomHabitUnitBlocEvent.createHabitUnit(event.dto));
          },
        );
    }
  }

  Future<void> _onUpdateHabitUnit(
    _UpdateHabitUnitEvent event,
    Emitter<CustomHabitUnitBlocState> emit,
  ) async {
    final result = await _habitFacade.updateHabitUnitUseCase(event.dto);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Custom unit updated successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to update custom unit. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(CustomHabitUnitBlocEvent.updateHabitUnit(event.dto));
          },
        );
    }
  }

  Future<void> _onDeleteHabitUnit(
    _DeleteHabitUnitEvent event,
    Emitter<CustomHabitUnitBlocState> emit,
  ) async {
    // Make sure to watch habits using this unit first
    add(CustomHabitUnitBlocEvent.watchHabitsUsingUnit(event.unit.id));

    // Check if unit is currently in use by any habit
    if (state.habitsUsingSelectedCustomUnit.isNotEmpty) {
      _snackBarService.showSnackBar(
        message: 'You cant delete unit that is currently used by some habit.',
        type: SnackBarType.error,
      );
      return;
    }

    final result = await _habitFacade.deleteHabitUnitUseCase(event.unit.id);

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Custom unit deleted successfully.',
          type: SnackBarType.success,
          undoCallback: () {
            if (isClosed) return;
            add(CustomHabitUnitBlocEvent.undoHabitUnitDeletion(event.unit));
          },
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete custom unit. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(CustomHabitUnitBlocEvent.deleteHabitUnit(event.unit));
          },
        );
    }
  }

  Future<void> _onUndoHabitUnitDeletion(
    _UndoHabitUnitDeletionEvent event,
    Emitter<CustomHabitUnitBlocState> emit,
  ) async {
    final result = await _habitFacade.undoHabitUnitDeletionUseCase(
      event.unit.id,
    );

    switch (result) {
      case Success():
        _snackBarService.showSnackBar(
          message: 'Custom unit restored successfully.',
          type: SnackBarType.success,
        );
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to restore custom unit. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(CustomHabitUnitBlocEvent.undoHabitUnitDeletion(event.unit));
          },
        );
    }
  }
}
