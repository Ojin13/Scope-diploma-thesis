import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllGoalsUsecase implements UseCase<Stream<List<Goal>>, NoParams> {
  GetAllGoalsUsecase(this._goalRepository);
  final GoalRepository _goalRepository;

  @override
  Future<Result<Stream<List<Goal>>>> call(_) async {
    try {
      return _goalRepository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch goals';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
