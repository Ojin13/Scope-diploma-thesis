import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/in_memory_custom_habit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/usecases/dto/update_published_habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/update_published_habit_request_dto.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// only the author can call this, unit cannot change once published
@injectable
class UpdatePublishedHabitUseCase
    implements UseCase<void, UpdatePublishedHabitDto> {
  UpdatePublishedHabitUseCase(
    this._remoteDbDataSource,
    this._authRepository,
    this._premadeHabitRepository,
    this._habitIntervalRepository,
    this._inMemoryCustomHabitRepository,
  );
  final RemoteDbDataSource _remoteDbDataSource;
  final AuthRepository _authRepository;
  final PremadeHabitRepository _premadeHabitRepository;
  final HabitIntervalRepository _habitIntervalRepository;
  final InMemoryCustomHabitRepository _inMemoryCustomHabitRepository;

  @override
  Future<Result<void>> call(UpdatePublishedHabitDto dto) async {
    LoggerService.logDebug(
      'UpdatePublishedHabitUseCase: updating premadeHabit=${dto.premadeHabitId} '
      'isBadHabit=${dto.isBadHabit} category=${dto.categoryType.name} '
      'goalInterval=${dto.goalIntervalType.name} '
      'showInterval=${dto.showHabitIntervalType.name}',
    );
    if (_authRepository.isCurrentUserAnonymous()) {
      return const Failure('This action requires an account');
    }

    try {
      final requestDto = UpdatePublishedHabitRequestDto(
        premadeHabitId: dto.premadeHabitId,
        habitName: dto.habitName,
        description: dto.description,
        isBadHabit: dto.isBadHabit,
        iconCode: dto.iconCode,
        categoryType: dto.categoryType,
        statStrength: dto.statStrength,
        statIntelligence: dto.statIntelligence,
        statSocial: dto.statSocial,
        statVitality: dto.statVitality,
        statClarity: dto.statClarity,
        statCharisma: dto.statCharisma,
        statWillpower: dto.statWillpower,
        habitInterval: UpdatePublishedHabitIntervalDataDto(
          goalIntervalType: dto.goalIntervalType,
          showHabitIntervalType: dto.showHabitIntervalType,
          showHabitOnDays: dto.showHabitOnDays,
          completionGoal: dto.completionGoal,
        ),
      );

      final response = await _remoteDbDataSource.updatePublishedHabit(
        requestDto,
      );

      switch (response) {
        case Success():
          LoggerService.logDebug(
            'Successfully updated published habit: ${dto.premadeHabitId}',
          );

          await _updateLocalPremadeHabit(dto);

          // in-memory cache needs a refresh on next visit
          _inMemoryCustomHabitRepository.clear();

          return const Success(null);

        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update published habit';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }

  // mirrors the server update into the local DB so streams stay fresh
  Future<void> _updateLocalPremadeHabit(UpdatePublishedHabitDto dto) async {
    try {
      final habitResult = await _premadeHabitRepository.getById(
        dto.premadeHabitId,
      );

      if (habitResult is! Success<PremadeHabit>) {
        LoggerService.logWarning(
          'Could not find local premade habit ${dto.premadeHabitId} to update',
        );
        return;
      }

      final existingHabit = habitResult.value;

      final updatedHabit = existingHabit.copyWith(
        name: dto.habitName,
        description: dto.description,
        isBadHabit: dto.isBadHabit,
        habitIcon: HabitIconKey.values.byName(dto.iconCode),
        categoryType: dto.categoryType,
        statStrength: dto.statStrength,
        statIntelligence: dto.statIntelligence,
        statSocial: dto.statSocial,
        statVitality: dto.statVitality,
        statClarity: dto.statClarity,
        statCharisma: dto.statCharisma,
        statWillpower: dto.statWillpower,
      );

      await _premadeHabitRepository.update(updatedHabit);

      // fetch the interval directly since the embedded one may have empty FKs
      if (existingHabit.habitIntervals.isNotEmpty) {
        final intervalId = existingHabit.habitIntervals.first.id;
        final intervalResult = await _habitIntervalRepository.getById(
          intervalId,
        );

        if (intervalResult is Success<HabitInterval>) {
          final updatedInterval = intervalResult.value.copyWith(
            goalIntervalType: dto.goalIntervalType,
            showHabitIntervalType: dto.showHabitIntervalType,
            showHabitOnDays: dto.showHabitOnDays,
            completionGoal: dto.completionGoal,
          );

          await _habitIntervalRepository.update(updatedInterval);
        }
      }
    } on Exception catch (e, stackTrace) {
      // API update already succeeded, local drift is acceptable
      LoggerService.logError(
        'Failed to update local premade habit after API update',
        e,
        stackTrace,
      );
    }
  }
}
