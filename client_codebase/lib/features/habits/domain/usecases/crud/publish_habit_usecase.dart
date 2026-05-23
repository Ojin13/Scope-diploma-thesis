import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/data/mappers/habit_interval_mapper.dart';
import 'package:scope/features/habits/data/mappers/habit_unit_mapper.dart';
import 'package:scope/features/habits/data/mappers/premade_habit_mapper.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_banner_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/publish_habit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/publish_habit_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/publish_habit_response_dto.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class PublishHabitUseCase
    implements UseCase<PublishHabitResponseDto, PublishHabitDto> {
  PublishHabitUseCase(
    this._remoteDbDataSource,
    this._premadeHabitRepository,
    this._habitRepository,
    this._habitUnitRepository,
    this._habitIntervalRepository,
    this._updateHabitBannerUseCase,
    this._authRepository,
  );
  final RemoteDbDataSource _remoteDbDataSource;
  final AuthRepository _authRepository;
  final PremadeHabitRepository _premadeHabitRepository;
  final HabitRepository _habitRepository;
  final HabitUnitRepository _habitUnitRepository;
  final HabitIntervalRepository _habitIntervalRepository;
  final UpdateHabitBannerUseCase _updateHabitBannerUseCase;

  @override
  Future<Result<PublishHabitResponseDto>> call(PublishHabitDto dto) async {
    LoggerService.logDebug(
      'PublishHabitUseCase: publishing habit=${dto.habit.id} '
      'category=${dto.habit.categoryType.name} '
      'isBadHabit=${dto.habit.isBadHabit}',
    );
    if (_authRepository.isCurrentUserAnonymous()) {
      return const Failure('Publishing requires an account');
    }

    try {
      final habit = dto.habit;

      final currentInterval = habit.getCurrentInterval();
      if (currentInterval == null) {
        const msg = 'Habit has no active interval';
        LoggerService.logDebug(msg);
        return const Failure(msg);
      }

      // banner filename is set separately via the confirm endpoint
      final requestDto = PublishHabitRequestDto(
        habitName: habit.name,
        description: habit.description,
        isBadHabit: habit.isBadHabit,
        iconCode: habit.habitIcon.name,
        categoryType: habit.categoryType,
        statStrength: habit.statStrength,
        statIntelligence: habit.statIntelligence,
        statSocial: habit.statSocial,
        statVitality: habit.statVitality,
        statClarity: habit.statClarity,
        statCharisma: habit.statCharisma,
        statWillpower: habit.statWillpower,
        habitUnit: PublishHabitUnitDataDto(
          id: habit.habitUnit.id,
          name: habit.habitUnit.name,
          unitType: habit.habitUnit.unitType,
          isGlobal: habit.habitUnit.isGlobal,
        ),
        habitInterval: PublishHabitIntervalDataDto(
          goalIntervalType: currentInterval.goalIntervalType,
          showHabitIntervalType: currentInterval.showHabitIntervalType,
          showHabitOnDays: currentInterval.showHabitOnDays,
          completionGoal: currentInterval.completionGoal,
          habitUnitId: currentInterval.habitUnitId,
          goalUnitId: currentInterval.goalUnitId,
        ),
      );

      final response = await _remoteDbDataSource.publishHabit(requestDto);

      switch (response) {
        case Success(value: final publishResponse):
          final uploadResult = await _updateHabitBannerUseCase(
            UpdateHabitBannerDto(
              premadeHabitId: publishResponse.premadeHabitId,
              imageData: dto.imageData,
              contentType: dto.contentType,
            ),
          );

          if (uploadResult is Failure) {
            // banner can still be updated later
            LoggerService.logWarning(
              'Banner image upload failed: ${uploadResult.message}',
            );
          }

          await _fetchAndSaveNewPremadeHabit(
            publishResponse.premadeHabitId,
            habit,
          );

          await _updateLocalHabitWithPublishedVersion(
            habit,
            publishResponse.premadeHabitId,
          );

          return Success(publishResponse);

        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to publish habit';
      LoggerService.logError(msg, e, stackTrace);
      return Failure('$msg: $e');
    }
  }

  Future<void> _fetchAndSaveNewPremadeHabit(
    String premadeHabitId,
    Habit originalHabit,
  ) async {
    try {
      final fetchResult = await _remoteDbDataSource.getPremadeHabitById(
        premadeHabitId,
      );

      switch (fetchResult) {
        case Success(value: final response):
          if (!response.unit.isGlobal) {
            final unit = await HabitUnitMapper.fromDto(
              response.unit,
              // published habits are never encrypted
              decryptFunction: (value) async => value,
            );
            await _habitUnitRepository.create(unit);
            LoggerService.logDebug('Saved custom habit unit: ${unit.id}');
          }

          final interval = HabitIntervalMapper.fromDto(response.interval);
          await _habitIntervalRepository.create(interval);
          LoggerService.logDebug('Saved interval: ${interval.id}');

          final premadeHabit = PremadeHabitMapper.fromDto(
            response.premadeHabit,
          );
          await _premadeHabitRepository.create(premadeHabit);
          LoggerService.logDebug(
            'Successfully saved new premade habit locally: $premadeHabitId',
          );

        case Failure(:final message):
          LoggerService.logWarning(
            'Failed to fetch new premade habit: $message',
          );
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Error fetching and saving new premade habit',
        e,
        stackTrace,
      );
    }
  }

  Future<void> _updateLocalHabitWithPublishedVersion(
    Habit habit,
    String publishedPremadeHabitId,
  ) async {
    try {
      final updatedHabit = habit.copyWith(
        isPublished: true,
        premadeHabitId: publishedPremadeHabitId,
      );

      await _habitRepository.update(updatedHabit);
      LoggerService.logDebug(
        'Updated local habit ${habit.id} with isPublished: true and premadeHabitId: $publishedPremadeHabitId',
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Error updating local habit with published version',
        e,
        stackTrace,
      );
    }
  }
}
