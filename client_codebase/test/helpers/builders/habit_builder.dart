import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';

import 'habit_unit_builder.dart';

class HabitBuilder {
  String _id = 'test-habit-id';
  String _name = 'Test Habit';
  String _description = 'Test habit description';
  bool _isBadHabit = false;
  String? _premadeHabitId;
  bool _isPublished = false;
  HabitUnit _habitUnit = HabitUnitBuilder().build();
  HabitCategoryType _categoryType = HabitCategoryType.fitness;
  List<HabitInterval> _habitIntervals = [];
  List<HabitCompletionLog> _completionLogs = [];
  HabitIconKey _habitIcon = HabitIconKey.star;
  DateTime _startDate = DateTime(2025, 6, 15);
  bool _isDeleted = false;
  DateTime? _endDate;
  int? _statStrength;
  int? _statIntelligence;
  int? _statSocial;
  int? _statVitality;
  int? _statClarity;
  int? _statCharisma;
  int? _statWillpower;
  int? _reminderMinuteOfDay;
  int _hpPercentage = 0;
  Soldier? _soldier;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  HabitBuilder withId(String id) {
    _id = id;
    return this;
  }

  HabitBuilder withName(String name) {
    _name = name;
    return this;
  }

  HabitBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  HabitBuilder asBadHabit() {
    _isBadHabit = true;
    return this;
  }

  HabitBuilder withPremadeHabitId(String id) {
    _premadeHabitId = id;
    return this;
  }

  HabitBuilder published() {
    _isPublished = true;
    return this;
  }

  HabitBuilder withHabitUnit(HabitUnit unit) {
    _habitUnit = unit;
    return this;
  }

  HabitBuilder withCategoryType(HabitCategoryType categoryType) {
    _categoryType = categoryType;
    return this;
  }

  HabitBuilder withIntervals(List<HabitInterval> intervals) {
    _habitIntervals = intervals;
    return this;
  }

  HabitBuilder withCompletionLogs(List<HabitCompletionLog> logs) {
    _completionLogs = logs;
    return this;
  }

  HabitBuilder withHabitIcon(HabitIconKey icon) {
    _habitIcon = icon;
    return this;
  }

  HabitBuilder withStartDate(DateTime date) {
    _startDate = date;
    return this;
  }

  HabitBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  HabitBuilder withEndDate(DateTime date) {
    _endDate = date;
    return this;
  }

  HabitBuilder withStatStrength(int val) {
    _statStrength = val;
    return this;
  }

  HabitBuilder withStatIntelligence(int val) {
    _statIntelligence = val;
    return this;
  }

  HabitBuilder withStatSocial(int val) {
    _statSocial = val;
    return this;
  }

  HabitBuilder withStatVitality(int val) {
    _statVitality = val;
    return this;
  }

  HabitBuilder withStatClarity(int val) {
    _statClarity = val;
    return this;
  }

  HabitBuilder withStatCharisma(int val) {
    _statCharisma = val;
    return this;
  }

  HabitBuilder withStatWillpower(int val) {
    _statWillpower = val;
    return this;
  }

  HabitBuilder withReminderMinuteOfDay(int minuteOfDay) {
    _reminderMinuteOfDay = minuteOfDay;
    return this;
  }

  HabitBuilder withHpPercentage(int hp) {
    _hpPercentage = hp;
    return this;
  }

  HabitBuilder withSoldier(Soldier soldier) {
    _soldier = soldier;
    return this;
  }

  HabitBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  HabitBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  Habit build() => Habit(
    id: _id,
    name: _name,
    description: _description,
    isBadHabit: _isBadHabit,
    premadeHabitId: _premadeHabitId,
    isPublished: _isPublished,
    habitUnit: _habitUnit,
    categoryType: _categoryType,
    habitIntervals: _habitIntervals,
    completionLogs: _completionLogs,
    habitIcon: _habitIcon,
    startDate: _startDate,
    isDeleted: _isDeleted,
    endDate: _endDate,
    statStrength: _statStrength,
    statIntelligence: _statIntelligence,
    statSocial: _statSocial,
    statVitality: _statVitality,
    statClarity: _statClarity,
    statCharisma: _statCharisma,
    statWillpower: _statWillpower,
    reminderMinuteOfDay: _reminderMinuteOfDay,
    hpPercentage: _hpPercentage,
    soldier: _soldier,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
