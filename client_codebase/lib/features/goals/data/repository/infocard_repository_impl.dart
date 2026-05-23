import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/data/data_source_factories/infocard_source_factory.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/goals/domain/repository/infocard_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/infocard_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: InfocardRepository)
class InfocardRepositoryImpl
    extends MultiSourceRepository<Infocard, InfocardsTableData>
    implements InfocardRepository {
  InfocardRepositoryImpl(this._infocardDao)
    : super(
        localDbDataSource: InfocardSourceFactory.createSource(_infocardDao),
      );

  final InfocardDao _infocardDao;

  @override
  Future<Result<void>> deleteByGoalIds(List<String> goalIds) async {
    try {
      await _infocardDao.softDeleteByGoalIds(goalIds);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete infocards by goal IDs';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
