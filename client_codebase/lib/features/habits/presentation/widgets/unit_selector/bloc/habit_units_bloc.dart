import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/services/habit_facade.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';

part 'habit_units_bloc.freezed.dart';
part 'habit_units_bloc_event.dart';

@injectable
class HabitUnitsBloc extends Bloc<HabitUnitsBlocEvent, List<HabitUnit>> {
  HabitUnitsBloc({
    required HabitFacade habitFacade,
    required SnackBarService snackBarService,
  }) : _habitFacade = habitFacade,
       _snackBarService = snackBarService,
       super([]) {
    on<HabitUnitsBlocEvent>(_onEvent);

    // Automatically start watching when the bloc is created
    add(const HabitUnitsBlocEvent.watchUnits());
  }
  final HabitFacade _habitFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    HabitUnitsBlocEvent event,
    Emitter<List<HabitUnit>> emit,
  ) async {
    await event.map(watchUnits: (e) => _onWatchHabitUnits(e, emit));
  }

  Future<void> _onWatchHabitUnits(
    _WatchHabitUnitsEvent event,
    Emitter<List<HabitUnit>> emit,
  ) async {
    final unitResult = (await _habitFacade.getAllHabitUnitsUseCase(
      NoParams(),
    )).getOrDefault(Stream<List<HabitUnit>>.value([]));

    await emit.forEach<List<HabitUnit>>(
      unitResult,
      onData: (units) => units.where((u) => !u.isArchived).toList(),
      onError: (error, stackTrace) {
        _snackBarService.showSnackBar(
          message: 'Failed to load habit units.',
          type: SnackBarType.error,
        );
        return state;
      },
    );
  }
}
