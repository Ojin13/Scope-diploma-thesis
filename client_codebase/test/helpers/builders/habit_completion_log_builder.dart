import 'package:scope/features/habits/domain/models/habit_completion_log.dart';

class HabitCompletionLogBuilder {
  String _id = 'test-completion-log-id';
  String _habitId = 'test-habit-id';
  String _unitId = 'test-goal-unit-id';
  String _intervalId = 'test-interval-id';
  double _logValue = 1;
  int _gainedExperience = 10;
  int? _gainedStrength;
  int? _gainedIntelligence;
  int? _gainedSocial;
  int? _gainedVitality;
  int? _gainedClarity;
  int? _gainedCharisma;
  int? _gainedWillpower;
  int _logPrice = 0;
  bool _isDeleted = false;
  bool _wonTimerBattle = false;
  String? _logNote;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);
  DateTime _logTime = DateTime(2025, 6, 15);

  HabitCompletionLogBuilder withId(String id) {
    _id = id;
    return this;
  }

  HabitCompletionLogBuilder withHabitId(String habitId) {
    _habitId = habitId;
    return this;
  }

  HabitCompletionLogBuilder withUnitId(String unitId) {
    _unitId = unitId;
    return this;
  }

  HabitCompletionLogBuilder withIntervalId(String intervalId) {
    _intervalId = intervalId;
    return this;
  }

  HabitCompletionLogBuilder withLogValue(double value) {
    _logValue = value;
    return this;
  }

  HabitCompletionLogBuilder withGainedExperience(int exp) {
    _gainedExperience = exp;
    return this;
  }

  HabitCompletionLogBuilder withGainedStrength(int val) {
    _gainedStrength = val;
    return this;
  }

  HabitCompletionLogBuilder withGainedIntelligence(int val) {
    _gainedIntelligence = val;
    return this;
  }

  HabitCompletionLogBuilder withGainedSocial(int val) {
    _gainedSocial = val;
    return this;
  }

  HabitCompletionLogBuilder withGainedVitality(int val) {
    _gainedVitality = val;
    return this;
  }

  HabitCompletionLogBuilder withGainedClarity(int val) {
    _gainedClarity = val;
    return this;
  }

  HabitCompletionLogBuilder withGainedCharisma(int val) {
    _gainedCharisma = val;
    return this;
  }

  HabitCompletionLogBuilder withGainedWillpower(int val) {
    _gainedWillpower = val;
    return this;
  }

  HabitCompletionLogBuilder withLogPrice(int price) {
    _logPrice = price;
    return this;
  }

  HabitCompletionLogBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  HabitCompletionLogBuilder withLogNote(String note) {
    _logNote = note;
    return this;
  }

  HabitCompletionLogBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  HabitCompletionLogBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  HabitCompletionLogBuilder withLogTime(DateTime date) {
    _logTime = date;
    return this;
  }

  HabitCompletionLogBuilder withWonTimerBattle({bool won = true}) {
    _wonTimerBattle = won;
    return this;
  }

  HabitCompletionLog build() => HabitCompletionLog(
    id: _id,
    habitId: _habitId,
    unitId: _unitId,
    intervalId: _intervalId,
    logValue: _logValue,
    gainedExperience: _gainedExperience,
    gainedStrength: _gainedStrength,
    gainedIntelligence: _gainedIntelligence,
    gainedSocial: _gainedSocial,
    gainedVitality: _gainedVitality,
    gainedClarity: _gainedClarity,
    gainedCharisma: _gainedCharisma,
    gainedWillpower: _gainedWillpower,
    logPrice: _logPrice,
    isDeleted: _isDeleted,
    wonTimerBattle: _wonTimerBattle,
    logNote: _logNote,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
    logTime: _logTime,
  );
}
