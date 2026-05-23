import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/data/mappers/goal_habit_connection_mapper.dart';
import 'package:scope/features/goals/domain/models/goal_habit_connection.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_habit_connector_dao.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@LazySingleton(as: GoalHabitConnectorRepository)
class GoalHabitConnectorRepositoryImpl implements GoalHabitConnectorRepository {
  GoalHabitConnectorRepositoryImpl(this._dao);
  final GoalHabitConnectorDao _dao;

  @override
  Result<Stream<List<GoalHabitConnection>>> getStream() {
    try {
      final stream = _dao.getAll().map(
        (entities) => entities.map((e) => e.toDomain()).toList(),
      );
      return Success(stream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get goal-habit connector stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> addConnection(String goalId, String habitId) async {
    try {
      final connector = GoalHabitConnectorsTableData(
        id: createUuid(),
        goalId: goalId,
        habitId: habitId,
        userId: CurrentUserService.getCurrentUserOrThrow().uid,
        createdAt: MockableDate.localNow(),
        updatedAtUtc: MockableDate.utcNow(),
        needsSync: true,
        isDeleted: false,
      );
      await _dao.insertEntity(connector, isDeleted: false, needsSync: true);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to add goal-habit connection';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeConnection(String goalId, String habitId) async {
    try {
      await _dao.deleteByGoalAndHabit(goalId, habitId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove goal-habit connection';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeAllByGoalId(String goalId) async {
    try {
      await _dao.deleteByGoalId(goalId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove goal-habit connections by goal ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeAllByGoalIds(List<String> goalIds) async {
    try {
      await _dao.softDeleteByGoalIds(goalIds);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove goal-habit connections by goal IDs';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> removeAllByHabitId(String habitId) async {
    try {
      await _dao.softDeleteByHabitId(habitId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to remove goal-habit connections by habit ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
