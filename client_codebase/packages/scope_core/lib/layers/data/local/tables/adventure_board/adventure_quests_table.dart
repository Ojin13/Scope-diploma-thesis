import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class AdventureQuestsTable extends BaseTable {
  // Quest identity
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get templateId => text()();
  TextColumn get journeyImagePath => text()();

  // Battle config
  TextColumn get tier => textEnum<AdventureQuestTier>()();
  IntColumn get maxSoldiers => integer().withDefault(const Constant(3))();
  BoolColumn get hasSoldierPhase =>
      boolean().withDefault(const Constant(false))();

  // Timer
  IntColumn get timerMinutes => integer()();
  DateTimeColumn get timerEndTime => dateTime().nullable()();

  // Snapshot of avatar level when quest was activated (for boss scaling)
  IntColumn get avatarLevelAtActivation => integer().nullable()();

  // Rewards (pre-generated, shown to user)
  IntColumn get goldReward => integer().withDefault(const Constant(0))();

  // Visibility
  DateTimeColumn get revealAt => dateTime()();

  // State
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  BoolColumn get isVictory => boolean().withDefault(const Constant(false))();
  BoolColumn get isDefeated => boolean().withDefault(const Constant(false))();

  // Owner of this quest
  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();
}
