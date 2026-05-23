import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_interval_source_factory.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/repository/habit_interval_repository.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_intervals_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: HabitIntervalRepository)
class HabitIntervalRepositoryImpl
    extends MultiSourceRepository<HabitInterval, HabitIntervalsTableData>
    implements HabitIntervalRepository {
  HabitIntervalRepositoryImpl(HabitIntervalsDao habitIntervalsDao)
    : super(
        localDbDataSource: HabitIntervalSourceFactory.createSource(
          habitIntervalsDao,
        ),
      );

  @override
  Future<Result<void>> deleteHabitIntervals(String habitId) async {
    try {
      final habitIntervalsDao =
          localDbDataSource!.localSourceDao as HabitIntervalsDao;
      await habitIntervalsDao.softDeleteByHabitId(habitId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      final msg = 'Failed to delete habit intervals for habit: $habitId';
      LoggerService.logError(msg, e, stackTrace);
      return Failure(msg);
    }
  }
}
