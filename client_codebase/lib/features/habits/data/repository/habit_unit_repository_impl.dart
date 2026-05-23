import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_unit_source_factory.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope_core/layers/data/local/daos/habits/habit_units_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: HabitUnitRepository)
class HabitUnitRepositoryImpl
    extends MultiSourceRepository<HabitUnit, HabitUnitsTableData>
    implements HabitUnitRepository {
  HabitUnitRepositoryImpl(HabitUnitsDao habitUnitsDao)
    : super(
        localDbDataSource: HabitUnitSourceFactory.createSource(habitUnitsDao),
      );

  @override
  Future<Result<HabitUnit>> archive(String id) async {
    try {
      final existingResult = await getById(id);

      switch (existingResult) {
        case Success(value: final unit):
          final archivedUnit = unit.copyWith(isArchived: true);
          return await update(archivedUnit);
        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to archive habit unit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<HabitUnit>> unarchive(String id) async {
    try {
      final existingResult = await getById(id);

      switch (existingResult) {
        case Success(value: final unit):
          final unarchivedUnit = unit.copyWith(isArchived: false);
          return await update(unarchivedUnit);
        case Failure(:final message):
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to unarchive habit unit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
