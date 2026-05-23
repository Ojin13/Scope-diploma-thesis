import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_dungeon_dto.freezed.dart';
part 'premade_dungeon_dto.g.dart';

@freezed
abstract class PremadeDungeonDto with _$PremadeDungeonDto {
  const factory PremadeDungeonDto({
    required String id,
    required String name,
    required String description,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    @Default(0) int backgroundImageIndex,
  }) = _PremadeDungeonDto;

  factory PremadeDungeonDto.fromJson(Map<String, Object?> json) =>
      _$PremadeDungeonDtoFromJson(json);
}
