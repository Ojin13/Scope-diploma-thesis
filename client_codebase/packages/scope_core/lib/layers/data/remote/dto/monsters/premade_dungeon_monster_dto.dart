import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_dungeon_monster_dto.freezed.dart';
part 'premade_dungeon_monster_dto.g.dart';

@freezed
abstract class PremadeDungeonMonsterDto with _$PremadeDungeonMonsterDto {
  const factory PremadeDungeonMonsterDto({
    required String id,
    required String premadeDungeonEncounterId,
    required String premadeMonsterId,
    required int level,
    required int position,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    @Default(1.0) double powerScalar,
    @Default(false) bool isBoss,
  }) = _PremadeDungeonMonsterDto;

  factory PremadeDungeonMonsterDto.fromJson(Map<String, Object?> json) =>
      _$PremadeDungeonMonsterDtoFromJson(json);
}
