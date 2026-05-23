import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'habit_unit.freezed.dart';

@freezed
abstract class HabitUnit with _$HabitUnit implements BaseModel {
  factory HabitUnit({
    required String id,
    required String name,
    required UnitType unitType,
    required bool isDeleted,
    // Reserved for default habit units common for all users (eg times, kg, minuts...)
    // Global units have no userId and no encryption.
    @Default(false) bool isGlobal,
    // Template units belong to custom premade habits (isGlobal=false, userId=null).
    // Fetched on-demand via Step 4 sync, never via the regular sync query.
    @Default(false) bool isTemplate,
    // Cloned units are user-owned copies of template units, created when a user adds a custom premade habit.
    // They skip encryption, are filtered from the unit selector UI, and lock the unit in completion panels.
    // Cleared on unlink (triggers encryption on next sync, makes unit selectable again).
    @Default(false) bool isClonedFromPremade,
    @Default(false) bool isArchived,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _HabitUnit;

  factory HabitUnit.empty(String id) {
    return HabitUnit(
      id: id,
      name: '',
      unitType: UnitType.custom,
      isDeleted: false,
    );
  }
  // Provide default values for dynamic fields
  HabitUnit._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.utcNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();
  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other is HabitUnit && other.id == id);

  @override
  int get hashCode => id.hashCode;

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
