import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeons_table.dart';

class PremadeDungeonEncountersTable extends BaseTable {
  TextColumn get premadeDungeonId =>
      text().references(PremadeDungeonsTable, #id, initiallyDeferred: true)();
  IntColumn get sortOrder => integer()();

  @override
  List<Set<Column>> get uniqueKeys => [
    {premadeDungeonId, sortOrder},
  ];
}
