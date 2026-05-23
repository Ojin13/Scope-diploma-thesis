import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/premade_habits_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/premade_dungeons_table.dart';

class PremadeDungeonRequiredHabitsTable extends BaseTable {
  TextColumn get premadeDungeonId =>
      text().references(PremadeDungeonsTable, #id, initiallyDeferred: true)();
  TextColumn get premadeHabitId =>
      text().references(PremadeHabitsTable, #id, initiallyDeferred: true)();

  @override
  List<Set<Column>> get uniqueKeys => [
    {premadeDungeonId, premadeHabitId},
  ];
}
