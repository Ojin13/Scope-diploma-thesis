import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_dungeon.freezed.dart';

@freezed
abstract class PremadeDungeon with _$PremadeDungeon implements BaseModel {
  factory PremadeDungeon({
    required String id,
    required String name,
    required String description,
    required bool isDeleted,
    @Default(0) int backgroundImageIndex,
    @Default([]) List<String> requiredPremadeHabitIds,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeDungeon;
  PremadeDungeon._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory PremadeDungeon.empty(String id) {
    return PremadeDungeon(
      id: id,
      name: '',
      description: '',
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
