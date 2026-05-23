import 'package:injectable/injectable.dart';
import 'package:scope/features/soldiers/data/data_source_factories/soldier_source_factory.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope_core/layers/data/local/daos/soldiers/soldier_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: SoldierRepository)
class SoldierRepositoryImpl
    extends MultiSourceRepository<Soldier, SoldiersTableData>
    implements SoldierRepository {
  SoldierRepositoryImpl(SoldierDao soldierDao)
    : _soldierDao = soldierDao,
      super(localDbDataSource: SoldierSourceFactory.createSource(soldierDao));

  final SoldierDao _soldierDao;

  @override
  Future<Result<void>> deleteByHabitId(String habitId) async {
    try {
      await _soldierDao.softDeleteByHabitId(habitId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete soldier by habit ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
