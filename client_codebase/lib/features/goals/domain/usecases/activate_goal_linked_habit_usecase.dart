import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/activate_goal_linked_habit_dto.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope/features/habits/domain/usecases/crud/create_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_creation_dto.dart';
import 'package:scope/features/habits/domain/usecases/dto/sealed_unit_type.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class ActivateGoalLinkedHabitUsecase
    implements UseCase<void, ActivateGoalLinkedHabitDto> {
  ActivateGoalLinkedHabitUsecase(
    this._habitRepository,
    this._premadeHabitRepository,
    this._createHabitUseCase,
    this._goalHabitConnectorRepository,
  );
  final HabitRepository _habitRepository;
  final PremadeHabitRepository _premadeHabitRepository;
  final CreateHabitUseCase _createHabitUseCase;
  final GoalHabitConnectorRepository _goalHabitConnectorRepository;

  @override
  Future<Result<void>> call(ActivateGoalLinkedHabitDto dto) async {
    LoggerService.logDebug(
      'ActivateGoalLinkedHabitUsecase: activating habit for goal=${dto.goalId} '
      'premadeHabitId=${dto.premadeHabitId}',
    );
    try {
      final existingHabitResult = await _habitRepository.getByPremadeHabitId(
        dto.premadeHabitId,
      );

      if (existingHabitResult is Failure) {
        const msg = 'Failed to check for existing habit';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final existingHabit = existingHabitResult.getValue();
      String habitId;

      if (existingHabit != null) {
        // reuse the existing habit
        habitId = existingHabit.id;
      } else {
        final premadeHabitResult = await _premadeHabitRepository.getById(
          dto.premadeHabitId,
        );

        if (premadeHabitResult is Failure) {
          const msg = 'Failed to fetch premade habit';
          LoggerService.logError(msg);
          return const Failure(msg);
        }

        final premadeHabit = premadeHabitResult.getValue()!;
        final interval = premadeHabit.habitIntervals.first;

        final creationDto = HabitCreationDto(
          name: premadeHabit.name,
          description: premadeHabit.description,
          isBadHabit: premadeHabit.isBadHabit,
          goalIntervalType: interval.goalIntervalType,
          showHabitIntervalType: interval.showHabitIntervalType,
          showHabitOnDays: interval.showHabitOnDays,
          completionGoal: interval.completionGoal,
          habitUnitChoice: ExistingHabitUnit(premadeHabit.habitUnit),
          goalUnitChoice: ExistingHabitUnit(premadeHabit.habitUnit),
          iconCode: premadeHabit.habitIcon.name,
          startDate: MockableDate.localNow(),
          category: premadeHabit.categoryType,
          premadeHabitId: premadeHabit.id,
          statStrength: premadeHabit.statStrength,
          statIntelligence: premadeHabit.statIntelligence,
          statSocial: premadeHabit.statSocial,
          statVitality: premadeHabit.statVitality,
          statClarity: premadeHabit.statClarity,
        );

        final createResult = await _createHabitUseCase(creationDto);

        switch (createResult) {
          case Success(:final value):
            habitId = value;
          case Failure(:final message):
            LoggerService.logError(
              'Failed to create habit from premade',
              message,
            );
            return const Failure('Failed to activate linked habit');
        }
      }

      return _goalHabitConnectorRepository.addConnection(dto.goalId, habitId);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to activate goal linked habit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
