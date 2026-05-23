import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetGoalByIdUsecase {
  GetGoalByIdUsecase(this._repository);

  final GoalRepository _repository;

  Future<Result<Goal>> call(String goalId) async {
    try {
      return await _repository.getById(goalId);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch goal by id';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
