import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_unit_creation_dto.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class CreateHabitUnitUseCase
    implements UseCase<HabitUnit, HabitUnitCreationDto> {
  CreateHabitUnitUseCase(this._habitUnitRepository);
  final HabitUnitRepository _habitUnitRepository;

  @override
  Future<Result<HabitUnit>> call(HabitUnitCreationDto dto) async {
    LoggerService.logDebug(
      'CreateHabitUnitUseCase: creating custom habit unit',
    );
    try {
      // Check for duplicate name
      final existingUnitsResult = await _habitUnitRepository.getSnapshot();

      switch (existingUnitsResult) {
        case Success(value: final existingUnits):
          final trimmedName = dto.name.trim().toLowerCase();
          final nameExists = existingUnits.any(
            (unit) => unit.name.trim().toLowerCase() == trimmedName,
          );

          if (nameExists) {
            const msg = 'A unit with this name already exists';
            LoggerService.logDebug(msg);
            return const Failure(msg);
          }
        case Failure():
          // If we can't check for duplicates, log but continue
          // (don't block creation if snapshot fails)
          LoggerService.logDebug(
            'Could not check for duplicate unit names, proceeding with creation',
          );
      }

      final newUnit = HabitUnit(
        id: createUuid(),
        name: dto.name,
        unitType: UnitType.custom,
        isDeleted: false,
      );

      final result = await _habitUnitRepository.create(newUnit);

      switch (result) {
        case Success(:final value):
          LoggerService.logDebug('Created custom habit unit: ${value.name}');
          return Success(value);
        case Failure(:final message):
          LoggerService.logError('Failed to create habit unit', message);
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create custom habit unit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
