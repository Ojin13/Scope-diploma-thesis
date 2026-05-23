import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_log_source_factory.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_completion_logs_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: HabitCompletionLogRepository)
class HabitCompletionLogRepositoryImpl
    extends
        MultiSourceRepository<HabitCompletionLog, HabitCompletionLogsTableData>
    implements HabitCompletionLogRepository {
  HabitCompletionLogRepositoryImpl(
    HabitCompletionLogsDao habitCompletionLogDao,
    this.authRepository,
  ) : super(
        localDbDataSource: HabitCompletionLogSourceFactory.createSource(
          habitCompletionLogDao,
        ),
      );
  final AuthRepository authRepository;

  @override
  Future<Result<HabitCompletionLog>> logHabitCompletion({
    required Habit habit,
    required double quantity,
    required HabitUnit habitUnit,
    required DateTime timestamp,
    required int gainedExperience,
    int? gainedStrength,
    int? gainedIntelligence,
    int? gainedSocial,
    int? gainedVitality,
    int? gainedClarity,
    int? gainedCharisma,
    int? gainedWillpower,
    String? note,
    int logPrice = 0,
  }) async {
    try {
      final currentInterval = habit.getCurrentInterval();
      if (currentInterval == null) {
        const msg =
            'Cant log completion for selected date - no active interval in that period';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final newCompletion = HabitCompletionLog(
        id: createUuid(),
        habitId: habit.id,
        logValue: quantity,
        intervalId: currentInterval.id,
        unitId: habitUnit.id,
        gainedExperience: gainedExperience,
        gainedStrength: gainedStrength,
        gainedIntelligence: gainedIntelligence,
        gainedSocial: gainedSocial,
        gainedVitality: gainedVitality,
        gainedClarity: gainedClarity,
        gainedCharisma: gainedCharisma,
        gainedWillpower: gainedWillpower,
        logPrice: logPrice,
        logNote: note,
        logTime: timestamp,
        isDeleted: false,
      );

      return await create(newCompletion);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create new habit completion log';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> deleteHabitCompletionLogs(String habitId) async {
    try {
      final completionLogDao =
          localDbDataSource!.localSourceDao as HabitCompletionLogsDao;
      await completionLogDao.softDeleteByHabitId(habitId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to delete habit completion logs for habit: $habitId';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }

  @override
  Future<Result<void>> reassignInterval({
    required String fromIntervalId,
    required String toIntervalId,
  }) async {
    try {
      final completionLogDao =
          localDbDataSource!.localSourceDao as HabitCompletionLogsDao;
      await completionLogDao.reassignInterval(
        fromIntervalId: fromIntervalId,
        toIntervalId: toIntervalId,
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to reassign completion logs to new interval';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
