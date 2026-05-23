import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/events/user_event_table.dart';

part 'user_event_dao.g.dart';

@DriftAccessor(tables: [UserEventsTable])
@lazySingleton
class UserEventsDao extends BaseDao<UserEventsTable, UserEventsTableData>
    with _$UserEventsDaoMixin {
  UserEventsDao(AppDatabase db) : super(db, db.userEventsTable);
}
