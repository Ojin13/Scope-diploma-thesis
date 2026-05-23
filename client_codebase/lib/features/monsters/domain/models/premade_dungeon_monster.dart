import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_dungeon_monster.freezed.dart';

@freezed
abstract class PremadeDungeonMonster
    with _$PremadeDungeonMonster
    implements BaseModel {
  factory PremadeDungeonMonster({
    required String id,
    required String premadeDungeonEncounterId,
    required String premadeMonsterId,
    required int level,
    required int position,
    @Default(1.0) double powerScalar,
    @Default(false) bool isBoss,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeDungeonMonster;
  PremadeDungeonMonster._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
