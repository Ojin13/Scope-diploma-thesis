import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_dungeon_required_habit_dto.freezed.dart';
part 'premade_dungeon_required_habit_dto.g.dart';

@freezed
abstract class PremadeDungeonRequiredHabitDto
    with _$PremadeDungeonRequiredHabitDto {
  const factory PremadeDungeonRequiredHabitDto({
    required String id,
    required String premadeDungeonId,
    required String premadeHabitId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _PremadeDungeonRequiredHabitDto;

  factory PremadeDungeonRequiredHabitDto.fromJson(
    Map<String, Object?> json,
  ) => _$PremadeDungeonRequiredHabitDtoFromJson(json);
}
