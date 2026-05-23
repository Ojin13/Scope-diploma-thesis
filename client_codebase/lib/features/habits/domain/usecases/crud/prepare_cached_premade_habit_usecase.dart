import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/data/mappers/custom_premade_habit_mapper.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/usecases/dto/prepared_cached_habit_result.dart';
import 'package:scope_core/layers/data/remote/dto/habits/get_all_custom_premade_habits_response_dto.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// persists a cached custom premade habit locally so it can be cloned into a habit
// custom units get a fresh local clone, global units reuse the existing one
@injectable
class PrepareCachedPremadeHabitUseCase
    implements UseCase<PreparedCachedHabitResult, CustomPremadeHabitDto> {
  PrepareCachedPremadeHabitUseCase(
    this._premadeHabitRepository,
    this._habitUnitRepository,
    this._habitIntervalRepository,
    this._unitOfWork,
  );
  final PremadeHabitRepository _premadeHabitRepository;
  final HabitUnitRepository _habitUnitRepository;
  final HabitIntervalRepository _habitIntervalRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<PreparedCachedHabitResult>> call(
    CustomPremadeHabitDto dto,
  ) async {
    LoggerService.logDebug(
      'PrepareCachedPremadeHabitUseCase: preparing premadeHabit=${dto.id} '
      'unitIsGlobal=${dto.unit.isGlobal}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        final localUnit = await _handleUnit(dto);

        await _saveOrUpdateInterval(dto.interval);

        await _saveOrUpdatePremadeHabit(dto);

        return Success(
          PreparedCachedHabitResult(
            localUnit: localUnit,
            premadeHabitId: dto.id,
          ),
        );
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to prepare cached premade habit for local storage';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }

  Future<HabitUnit> _handleUnit(CustomPremadeHabitDto dto) async {
    final unitDto = dto.unit;

    if (unitDto.isGlobal) {
      return CustomPremadeHabitMapper.unitToDomain(unitDto);
    }

    await _saveOrUpdateUnit(unitDto);

    final clonedUnit = CustomPremadeHabitMapper.createClonedUnit(
      dto: unitDto,
      premadeHabitId: dto.id,
    );

    final cloneResult = await _habitUnitRepository.create(clonedUnit);
    switch (cloneResult) {
      case Success(:final value):
        return value;
      case Failure(:final message):
        throw Exception('Failed to create local unit clone: $message');
    }
  }

  // includes soft-deleted records so re-clone after unlink or archive restores them
  Future<void> _saveOrUpdateUnit(CustomPremadeHabitUnitDto dto) async {
    final unit = CustomPremadeHabitMapper.unitToDomain(dto);

    final existingResult = await _habitUnitRepository.getByIdIncludingDeleted(
      dto.id,
    );

    switch (existingResult) {
      case Success():
        final updateResult = await _habitUnitRepository.update(unit);
        switch (updateResult) {
          case Success():
            LoggerService.logDebug('Updated existing template unit: ${dto.id}');
          case Failure(:final message):
            throw Exception('Failed to update unit: $message');
        }

      case Failure():
        final createResult = await _habitUnitRepository.create(unit);
        switch (createResult) {
          case Success():
            LoggerService.logDebug('Created new template unit: ${dto.id}');
          case Failure(:final message):
            throw Exception('Failed to create unit: $message');
        }
    }
  }

  Future<void> _saveOrUpdateInterval(CustomPremadeHabitIntervalDto dto) async {
    final interval = CustomPremadeHabitMapper.intervalToDomain(dto);

    final existingResult = await _habitIntervalRepository
        .getByIdIncludingDeleted(dto.id);

    switch (existingResult) {
      case Success():
        final updateResult = await _habitIntervalRepository.update(interval);
        switch (updateResult) {
          case Success():
            LoggerService.logDebug(
              'Updated existing interval template: ${dto.id}',
            );
          case Failure(:final message):
            throw Exception('Failed to update interval: $message');
        }

      case Failure():
        final createResult = await _habitIntervalRepository.create(interval);
        switch (createResult) {
          case Success():
            LoggerService.logDebug('Created new interval template: ${dto.id}');
          case Failure(:final message):
            throw Exception('Failed to create interval: $message');
        }
    }
  }

  Future<void> _saveOrUpdatePremadeHabit(CustomPremadeHabitDto dto) async {
    final premadeHabit = CustomPremadeHabitMapper.toDomain(dto);

    final existingResult = await _premadeHabitRepository
        .getByIdIncludingDeleted(dto.id);

    switch (existingResult) {
      case Success():
        final updateResult = await _premadeHabitRepository.update(premadeHabit);
        switch (updateResult) {
          case Success():
            LoggerService.logDebug('Updated existing premade habit: ${dto.id}');
          case Failure(:final message):
            throw Exception('Failed to update premade habit: $message');
        }

      case Failure():
        final createResult = await _premadeHabitRepository.create(premadeHabit);
        switch (createResult) {
          case Success():
            LoggerService.logDebug('Created new premade habit: ${dto.id}');
          case Failure(:final message):
            throw Exception('Failed to create premade habit: $message');
        }
    }
  }
}
