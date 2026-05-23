import 'package:injectable/injectable.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/daos/tasks/time_period_dao.dart';
import 'package:scope_core/layers/data/local/data_source_factories/time_period_source_factory.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/encryption_service.dart';

@LazySingleton(as: TimePeriodRepository)
class TimePeriodRepositoryImpl
    extends MultiSourceRepository<TimePeriod, TimePeriodsTableData>
    implements TimePeriodRepository {
  TimePeriodRepositoryImpl(
    TimePeriodDao timePeriodDao,
    this.encryptionService,
  ) : super(
        localDbDataSource: TimePeriodSourceFactory.createSource(timePeriodDao),
      );
  final EncryptionService encryptionService;

  @override
  Future<Result<TimePeriod>> handleTimePeriodInitialization({
    required TimePeriodType timePeriodType,
    required DateTime timePeriodValue,
  }) async {
    // Check if a TimePeriod with the same type and value already exists
    final timePeriods = await getSnapshot();

    switch (timePeriods) {
      case Failure():
        {
          throw Exception('Failed to fetch time periods');
        }
      case Success(value: final List<TimePeriod> existingTimePeriods):
        {
          final existingTimePeriod = existingTimePeriods.firstWhere(
            (tp) =>
                tp.timePeriodType == timePeriodType &&
                tp.timeValue.isSameDay(timePeriodValue),
            orElse: () => TimePeriod.empty(''),
          );

          if (existingTimePeriod.id.isNotEmpty) {
            return Success(existingTimePeriod);
          }
        }
    }

    // If it does not exist, create a new one
    // Time periods are global (no user ownership)
    final newTimePeriodId = TimePeriod.generateId(
      timePeriodType: timePeriodType,
      timeValue: timePeriodValue,
    );
    final newTimePeriod = TimePeriod(
      id: newTimePeriodId,
      timePeriodType: timePeriodType,
      timeValue: timePeriodValue,
      isDeleted: false,
    );

    final creationResult = await create(newTimePeriod);
    return creationResult;
  }
}
