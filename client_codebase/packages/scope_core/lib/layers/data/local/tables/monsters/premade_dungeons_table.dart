import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';

class PremadeDungeonsTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text()();
  IntColumn get backgroundImageIndex =>
      integer().withDefault(const Constant(0))();
}
