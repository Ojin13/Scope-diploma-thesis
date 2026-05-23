import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_dungeon_required_habit.freezed.dart';

@freezed
abstract class PremadeDungeonRequiredHabit
    with _$PremadeDungeonRequiredHabit
    implements BaseModel {
  factory PremadeDungeonRequiredHabit({
    required String id,
    required String premadeDungeonId,
    required String premadeHabitId,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeDungeonRequiredHabit;

  PremadeDungeonRequiredHabit._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
