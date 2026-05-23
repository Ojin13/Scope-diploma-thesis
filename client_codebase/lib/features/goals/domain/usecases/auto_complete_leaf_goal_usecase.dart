import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// caller must commit the triggering write before calling so hydration is fresh
@injectable
class CheckLeafGoalAutoCompletionUsecase {
  CheckLeafGoalAutoCompletionUsecase(this._goalRepository);

  final GoalRepository _goalRepository;

  Future<Result<Goal?>> call(String goalId) async {
    try {
      final goalResult = await _goalRepository.getHydratedById(goalId);
      if (goalResult is Failure) {
        LoggerService.logError(
          '[AutoComplete] Failed to hydrate goal: $goalId',
        );
        return const Failure('Failed to hydrate goal for auto-completion');
      }

      final goal = goalResult.getValue();
      if (goal == null) {
        LoggerService.logDebug('[AutoComplete] Goal not found: $goalId');
        return const Success(null);
      }

      // premade leaves only
      if (goal.premadeGoalId == null) return const Success(null);
      if (goal.subGoals.isNotEmpty) return const Success(null);
      if (goal.isCompleted) return const Success(null);

      // journals are optional, don't gate on them
      if (!goal.isContentComplete) {
        return const Success(null);
      }

      return Success(goal);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        '[AutoComplete] Error checking goal: $goalId',
        e,
        stackTrace,
      );
      return const Failure('Error checking goal auto-completion');
    }
  }
}
