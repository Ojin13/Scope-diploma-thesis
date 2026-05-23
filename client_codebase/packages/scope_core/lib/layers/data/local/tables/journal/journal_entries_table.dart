import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/goals/goals_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/guided_journal_question_sets_table.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/local/tables/users/users_table.dart';

class JournalEntriesTable extends BaseTable {
  // Encrypted.
  TextColumn get headline => text()();

  // Encrypted.
  TextColumn get content => text()();

  TextColumn get timePeriodId =>
      text().references(TimePeriodsTable, #id, initiallyDeferred: true)();

  TextColumn get userId =>
      text().references(UsersTable, #id, initiallyDeferred: true)();

  // Null for free-form entries. Not encrypted.
  TextColumn get guidedJournalQuestionSetId => text().nullable().references(
    GuidedJournalQuestionSetsTable,
    #id,
    initiallyDeferred: true,
  )();
  IntColumn get gainedStrength => integer().nullable()();
  IntColumn get gainedIntelligence => integer().nullable()();
  IntColumn get gainedSocial => integer().nullable()();
  IntColumn get gainedVitality => integer().nullable()();
  IntColumn get gainedClarity => integer().nullable()();
  IntColumn get gainedCharisma => integer().nullable()();
  IntColumn get gainedWillpower => integer().nullable()();
  DateTimeColumn get aiAnalyzedAtUtc => dateTime().nullable()();

  // normalWrite, plan, or retrospection.
  TextColumn get purpose => textEnum<JournalEntryPurpose>().withDefault(
    Constant(JournalEntryPurpose.normalWrite.name),
  )();

  // Set when the entry was created from a goal journal prompt.
  TextColumn get goalId =>
      text().nullable().references(GoalsTable, #id, initiallyDeferred: true)();

  static String timePeriodIdColumnKey = 'time_period_id';
  static String goalIdColumnKey = 'goal_id';
}
