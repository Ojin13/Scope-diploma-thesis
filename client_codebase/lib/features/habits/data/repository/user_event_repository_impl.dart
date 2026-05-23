import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/data/data_source_factories/user_event_source_factory.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope_core/layers/data/local/daos/events/user_event_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: UserEventRepository)
class UserEventRepositoryImpl
    extends MultiSourceRepository<UserEvent, UserEventsTableData>
    implements UserEventRepository {
  UserEventRepositoryImpl(UserEventsDao userEventsDao)
    : _userEventsDao = userEventsDao,
      super(
        localDbDataSource: UserEventSourceFactory.createSource(userEventsDao),
      );
  final UserEventsDao _userEventsDao;

  @override
  Future<Result<void>> deleteByIds(List<String> ids) async {
    try {
      await _userEventsDao.deletePermanentlyByIds(ids);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete user events';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
