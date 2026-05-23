import 'package:drift/drift.dart';

import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';

// Queue of user events waiting to sync to the backend.
class UserEventsTable extends BaseTable {
  TextColumn get eventType => textEnum<UserEventType>()();

  // JSON payload shaped by the eventType.
  TextColumn get eventData => text()();
}
