import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';

class PremadeMonstersTable extends BaseTable {
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get monsterClass => textEnum<MonsterClassType>()();
  IntColumn get armorWeight => integer()();
  IntColumn get strengthWeight => integer()();
  IntColumn get intelligenceWeight => integer()();
  IntColumn get speedWeight => integer()();
  IntColumn get luckWeight => integer()();
  IntColumn get vitalityWeight => integer()();
  TextColumn get imagePath => text()();
  TextColumn get iconPath => text().nullable()();
  TextColumn get element => text().nullable()();
}
