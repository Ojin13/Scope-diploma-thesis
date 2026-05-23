import 'package:freezed_annotation/freezed_annotation.dart';

part 'adventure_quest_monster_dto.freezed.dart';
part 'adventure_quest_monster_dto.g.dart';

@freezed
abstract class AdventureQuestMonsterDto with _$AdventureQuestMonsterDto {
  const factory AdventureQuestMonsterDto({
    required String id,
    required String adventureQuestId,
    required String premadeMonsterId,
    required int level,
    required int position,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? userId,
    @Default(1.0) double powerScalar,
    @Default(false) bool isBoss,
  }) = _AdventureQuestMonsterDto;

  factory AdventureQuestMonsterDto.fromJson(Map<String, Object?> json) =>
      _$AdventureQuestMonsterDtoFromJson(json);
}
