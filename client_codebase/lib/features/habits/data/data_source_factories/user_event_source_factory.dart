import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/habits/data/mappers/queue_event_mapper.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/events/user_event_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/events/user_event_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class UserEventSourceFactory {
  static String dataSourceKey = 'user_events';

  static LocalDbDataSource<UserEvent, UserEventsTableData> createSource(
    UserEventsDao userEventsDao,
  ) {
    return LocalDbDataSource<UserEvent, UserEventsTableData>(
      localSourceDao:
          userEventsDao as BaseDao<UserEventsTable, UserEventsTableData>,
      toEntity: UserEventMapper.toEntity,
      toDomain: UserEventMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'user_event',
    );
  }
}
