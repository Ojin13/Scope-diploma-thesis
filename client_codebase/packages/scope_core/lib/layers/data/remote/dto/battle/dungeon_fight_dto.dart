import 'package:freezed_annotation/freezed_annotation.dart';

part 'dungeon_fight_dto.freezed.dart';
part 'dungeon_fight_dto.g.dart';

@freezed
abstract class DungeonFightDto with _$DungeonFightDto {
  const factory DungeonFightDto({
    required String id,
    required String dungeonId,
    required bool isVictory,
    required int numberOfAttempts,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _DungeonFightDto;

  factory DungeonFightDto.fromJson(Map<String, Object?> json) =>
      _$DungeonFightDtoFromJson(json);
}
