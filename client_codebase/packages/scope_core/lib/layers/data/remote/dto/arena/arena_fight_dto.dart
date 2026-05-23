import 'package:freezed_annotation/freezed_annotation.dart';

part 'arena_fight_dto.freezed.dart';
part 'arena_fight_dto.g.dart';

@freezed
abstract class ArenaFightDto with _$ArenaFightDto {
  const factory ArenaFightDto({
    required String id,
    required String opponentId,
    required bool isVictory,
    required int numberOfTurns,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _ArenaFightDto;

  factory ArenaFightDto.fromJson(Map<String, Object?> json) =>
      _$ArenaFightDtoFromJson(json);
}
