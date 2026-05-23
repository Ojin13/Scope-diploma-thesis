import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';

enum TimePeriodType { day, week, month, year }

// Global date containers (day, week, month, year) shared by all users.
// No user ownership.
class TimePeriodsTable extends BaseTable {
  DateTimeColumn get timeValue => dateTime()();
  TextColumn get timePeriodType => textEnum<TimePeriodType>()();
}

String getTimePeriodName(TimePeriodType type) {
  switch (type) {
    case TimePeriodType.day:
      return 'day';
    case TimePeriodType.week:
      return 'week';
    case TimePeriodType.month:
      return 'month';
    case TimePeriodType.year:
      return 'year';
  }
}
