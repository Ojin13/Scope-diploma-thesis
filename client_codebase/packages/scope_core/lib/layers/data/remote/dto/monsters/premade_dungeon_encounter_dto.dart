import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_dungeon_encounter_dto.freezed.dart';
part 'premade_dungeon_encounter_dto.g.dart';

@freezed
abstract class PremadeDungeonEncounterDto with _$PremadeDungeonEncounterDto {
  const factory PremadeDungeonEncounterDto({
    required String id,
    required String premadeDungeonId,
    required int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _PremadeDungeonEncounterDto;

  factory PremadeDungeonEncounterDto.fromJson(Map<String, Object?> json) =>
      _$PremadeDungeonEncounterDtoFromJson(json);
}
