import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/data/mappers/premade_goal_habit_connection_mapper.dart';
import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_habit_connector_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_habit_connector_dao.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: PremadeGoalHabitConnectorRepository)
class PremadeGoalHabitConnectorRepositoryImpl
    implements PremadeGoalHabitConnectorRepository {
  PremadeGoalHabitConnectorRepositoryImpl(this._dao);
  final PremadeGoalHabitConnectorDao _dao;

  @override
  Result<Stream<List<PremadeGoalHabitConnection>>> getStream() {
    try {
      final stream = _dao.getAll().map(
        (entities) => entities.map((e) => e.toDomain()).toList(),
      );
      return Success(stream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get premade goal-habit connector stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
