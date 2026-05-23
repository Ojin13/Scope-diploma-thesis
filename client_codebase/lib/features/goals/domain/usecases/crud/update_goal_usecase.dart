import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/usecases/dto/goal_update_dto.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UpdateGoalUsecase implements UseCase<void, GoalUpdateDto> {
  UpdateGoalUsecase(this._goalRepository, this._unitOfWork);
  final GoalRepository _goalRepository;
  final UnitOfWork _unitOfWork;

  @override
  Future<Result<void>> call(GoalUpdateDto dto) async {
    LoggerService.logDebug(
      'UpdateGoalUsecase: updating goal=${dto.goal.id} '
      'nameChanged=${dto.name != null} '
      'descriptionChanged=${dto.description != null} '
      'motivationChanged=${dto.motivation != null} '
      'desiredOutcomeChanged=${dto.desiredOutcome != null} '
      'timePeriodChanged=${dto.timePeriod != null} '
      'categoryChanged=${dto.category != null}',
    );
    try {
      return await _unitOfWork.transaction(() async {
        final updatedGoal = dto.goal.copyWith(
          name: dto.name ?? dto.goal.name,
          description: dto.description ?? dto.goal.description,
          motivation: dto.motivation == null
              ? dto.goal.motivation
              : (dto.motivation!.trim().isEmpty
                    ? null
                    : dto.motivation!.trim()),
          desiredOutcome: dto.desiredOutcome == null
              ? dto.goal.desiredOutcome
              : (dto.desiredOutcome!.trim().isEmpty
                    ? null
                    : dto.desiredOutcome!.trim()),
          timePeriod: dto.timePeriod ?? dto.goal.timePeriod,
          categoryType: dto.category ?? dto.goal.categoryType,
        );

        final result = await _goalRepository.update(updatedGoal);
        if (result is Failure) {
          throw Exception('Failed to update goal');
        }
        return result;
      });
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update goal';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
