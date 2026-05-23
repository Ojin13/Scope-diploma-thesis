import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

class SoldierBuilder {
  String _id = 'test-soldier-id';
  String _habitId = 'test-habit-id';
  String _name = 'Test Soldier';
  SoldierClassType _soldierClass = SoldierClassType.knight;
  int _armor = 5;
  int _strength = 5;
  int _intelligence = 5;
  int _speed = 5;
  int _luck = 5;
  int _vitality = 5;
  bool _isDeleted = false;
  int _level = 1;
  int _maxHp = 100;
  int _currentHp = 50;
  String _imagePath = '';
  DateTime _createdAt = DateTime.utc(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  SoldierBuilder withId(String id) {
    _id = id;
    return this;
  }

  SoldierBuilder withHabitId(String habitId) {
    _habitId = habitId;
    return this;
  }

  SoldierBuilder withName(String name) {
    _name = name;
    return this;
  }

  SoldierBuilder withSoldierClass(SoldierClassType soldierClass) {
    _soldierClass = soldierClass;
    return this;
  }

  SoldierBuilder withArmor(int armor) {
    _armor = armor;
    return this;
  }

  SoldierBuilder withStrength(int strength) {
    _strength = strength;
    return this;
  }

  SoldierBuilder withIntelligence(int intelligence) {
    _intelligence = intelligence;
    return this;
  }

  SoldierBuilder withSpeed(int speed) {
    _speed = speed;
    return this;
  }

  SoldierBuilder withLuck(int luck) {
    _luck = luck;
    return this;
  }

  SoldierBuilder withVitality(int vitality) {
    _vitality = vitality;
    return this;
  }

  SoldierBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  SoldierBuilder withLevel(int level) {
    _level = level;
    return this;
  }

  SoldierBuilder withMaxHp(int maxHp) {
    _maxHp = maxHp;
    return this;
  }

  SoldierBuilder withCurrentHp(int currentHp) {
    _currentHp = currentHp;
    return this;
  }

  SoldierBuilder withImagePath(String path) {
    _imagePath = path;
    return this;
  }

  SoldierBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  SoldierBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  Soldier build() => Soldier(
    id: _id,
    habitId: _habitId,
    name: _name,
    soldierClass: _soldierClass,
    armor: _armor,
    strength: _strength,
    intelligence: _intelligence,
    speed: _speed,
    luck: _luck,
    vitality: _vitality,
    isDeleted: _isDeleted,
    level: _level,
    maxHp: _maxHp,
    currentHp: _currentHp,
    imagePath: _imagePath,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
