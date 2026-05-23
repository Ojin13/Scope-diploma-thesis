import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'dungeon_fight.freezed.dart';

@freezed
abstract class DungeonFight with _$DungeonFight implements BaseModel {
  factory DungeonFight({
    required String id,
    required String dungeonId,
    required bool isVictory,
    @Default(0) int numberOfAttempts,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _DungeonFight;

  DungeonFight._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
