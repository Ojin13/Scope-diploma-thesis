import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_unit_update_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UpdateHabitUnitUseCase implements UseCase<HabitUnit, HabitUnitUpdateDto> {
  UpdateHabitUnitUseCase(this._habitUnitRepository);
  final HabitUnitRepository _habitUnitRepository;

  @override
  Future<Result<HabitUnit>> call(HabitUnitUpdateDto dto) async {
    LoggerService.logDebug(
      'UpdateHabitUnitUseCase: updating habitUnit=${dto.id}',
    );
    try {
      // Get the existing unit
      final existingUnitResult = await _habitUnitRepository.getById(dto.id);

      switch (existingUnitResult) {
        case Success(value: final existingUnit):
          // Check for duplicate name (excluding current unit)
          final existingUnitsResult = await _habitUnitRepository.getSnapshot();

          switch (existingUnitsResult) {
            case Success(value: final existingUnits):
              final trimmedName = dto.name.trim().toLowerCase();
              final nameExists = existingUnits.any(
                (unit) =>
                    unit.id != dto.id &&
                    unit.name.trim().toLowerCase() == trimmedName,
              );

              if (nameExists) {
                const msg = 'A unit with this name already exists';
                LoggerService.logDebug(msg);
                return const Failure(msg);
              }
            case Failure():
              // If we can't check for duplicates, log but continue
              LoggerService.logDebug(
                'Could not check for duplicate unit names, proceeding with update',
              );
          }

          // Update the unit
          final updatedUnit = existingUnit.copyWith(name: dto.name);

          final result = await _habitUnitRepository.update(updatedUnit);

          switch (result) {
            case Success(:final value):
              LoggerService.logDebug(
                'Updated custom habit unit: ${value.name}',
              );
              return Success(value);
            case Failure(:final message):
              LoggerService.logError(
                'Failed to update habit unit',
                message,
              );
              return Failure(message);
          }
        case Failure(:final message):
          LoggerService.logError(
            'Failed to get habit unit for update',
            message,
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update custom habit unit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
