import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_habit_connector_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetPremadeGoalHabitConnectorsUseCase
    implements UseCase<Stream<List<PremadeGoalHabitConnection>>, NoParams> {
  GetPremadeGoalHabitConnectorsUseCase(this._repository);
  final PremadeGoalHabitConnectorRepository _repository;

  @override
  Future<Result<Stream<List<PremadeGoalHabitConnection>>>> call(_) async {
    try {
      return _repository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch premade goal-habit connectors';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
