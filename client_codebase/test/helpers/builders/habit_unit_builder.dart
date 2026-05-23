import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';

class HabitUnitBuilder {
  String _id = 'test-habit-unit-id';
  String _name = 'Test Unit';
  UnitType _unitType = UnitType.custom;
  bool _isDeleted = false;
  bool _isGlobal = false;
  bool _isTemplate = false;
  bool _isClonedFromPremade = false;
  bool _isArchived = false;
  DateTime _createdAt = DateTime.utc(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  HabitUnitBuilder withId(String id) {
    _id = id;
    return this;
  }

  HabitUnitBuilder withName(String name) {
    _name = name;
    return this;
  }

  HabitUnitBuilder withUnitType(UnitType unitType) {
    _unitType = unitType;
    return this;
  }

  HabitUnitBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  HabitUnitBuilder global() {
    _isGlobal = true;
    return this;
  }

  HabitUnitBuilder template() {
    _isTemplate = true;
    return this;
  }

  HabitUnitBuilder clonedFromPremade() {
    _isClonedFromPremade = true;
    return this;
  }

  HabitUnitBuilder archived() {
    _isArchived = true;
    return this;
  }

  HabitUnitBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  HabitUnitBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  HabitUnit build() => HabitUnit(
    id: _id,
    name: _name,
    unitType: _unitType,
    isDeleted: _isDeleted,
    isGlobal: _isGlobal,
    isTemplate: _isTemplate,
    isClonedFromPremade: _isClonedFromPremade,
    isArchived: _isArchived,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
