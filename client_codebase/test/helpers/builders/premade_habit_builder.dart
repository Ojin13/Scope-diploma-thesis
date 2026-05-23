import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/models/habit_interval.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';

import 'habit_unit_builder.dart';

class PremadeHabitBuilder {
  String _id = 'test-premade-habit-id';
  String _name = 'Test Premade Habit';
  String _description = 'Test premade habit description';
  bool _isBadHabit = false;
  UnitType _acceptedUnitType = UnitType.times;
  HabitUnit _habitUnit = HabitUnitBuilder().build();
  HabitCategoryType _categoryType = HabitCategoryType.fitness;
  List<HabitInterval> _habitIntervals = [];
  HabitIconKey _habitIcon = HabitIconKey.star;
  bool _isDeleted = false;
  int _numberOfUsers = 0;
  AppUser? _author;
  int? _statStrength;
  int? _statIntelligence;
  int? _statSocial;
  int? _statVitality;
  int? _statClarity;
  int? _statCharisma;
  int? _statWillpower;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  PremadeHabitBuilder withId(String id) {
    _id = id;
    return this;
  }

  PremadeHabitBuilder withName(String name) {
    _name = name;
    return this;
  }

  PremadeHabitBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  PremadeHabitBuilder asBadHabit() {
    _isBadHabit = true;
    return this;
  }

  PremadeHabitBuilder withAcceptedUnitType(UnitType type) {
    _acceptedUnitType = type;
    return this;
  }

  PremadeHabitBuilder withHabitUnit(HabitUnit unit) {
    _habitUnit = unit;
    return this;
  }

  PremadeHabitBuilder withCategoryType(HabitCategoryType categoryType) {
    _categoryType = categoryType;
    return this;
  }

  PremadeHabitBuilder withIntervals(List<HabitInterval> intervals) {
    _habitIntervals = intervals;
    return this;
  }

  PremadeHabitBuilder withHabitIcon(HabitIconKey icon) {
    _habitIcon = icon;
    return this;
  }

  PremadeHabitBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  PremadeHabitBuilder withNumberOfUsers(int count) {
    _numberOfUsers = count;
    return this;
  }

  PremadeHabitBuilder withAuthor(AppUser author) {
    _author = author;
    return this;
  }

  PremadeHabitBuilder withStatStrength(int value) {
    _statStrength = value;
    return this;
  }

  PremadeHabitBuilder withStatIntelligence(int value) {
    _statIntelligence = value;
    return this;
  }

  PremadeHabitBuilder withStatSocial(int value) {
    _statSocial = value;
    return this;
  }

  PremadeHabitBuilder withStatVitality(int value) {
    _statVitality = value;
    return this;
  }

  PremadeHabitBuilder withStatClarity(int value) {
    _statClarity = value;
    return this;
  }

  PremadeHabitBuilder withStatCharisma(int value) {
    _statCharisma = value;
    return this;
  }

  PremadeHabitBuilder withStatWillpower(int value) {
    _statWillpower = value;
    return this;
  }

  PremadeHabitBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  PremadeHabitBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  PremadeHabit build() => PremadeHabit(
    id: _id,
    name: _name,
    description: _description,
    isBadHabit: _isBadHabit,
    acceptedUnitType: _acceptedUnitType,
    habitUnit: _habitUnit,
    categoryType: _categoryType,
    habitIntervals: _habitIntervals,
    habitIcon: _habitIcon,
    isDeleted: _isDeleted,
    numberOfUsers: _numberOfUsers,
    author: _author,
    statStrength: _statStrength,
    statIntelligence: _statIntelligence,
    statSocial: _statSocial,
    statVitality: _statVitality,
    statClarity: _statClarity,
    statCharisma: _statCharisma,
    statWillpower: _statWillpower,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
