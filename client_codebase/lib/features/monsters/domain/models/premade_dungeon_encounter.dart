import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_dungeon_encounter.freezed.dart';

@freezed
abstract class PremadeDungeonEncounter
    with _$PremadeDungeonEncounter
    implements BaseModel {
  factory PremadeDungeonEncounter({
    required String id,
    required String premadeDungeonId,
    required int sortOrder,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeDungeonEncounter;
  PremadeDungeonEncounter._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
