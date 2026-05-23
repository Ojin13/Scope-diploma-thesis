import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';

part 'adventure_quest_dto.freezed.dart';
part 'adventure_quest_dto.g.dart';

@freezed
abstract class AdventureQuestDto with _$AdventureQuestDto {
  const factory AdventureQuestDto({
    required String id,
    required String name,
    required String description,
    required String templateId,
    required String journeyImagePath,
    required AdventureQuestTier tier,
    required int maxSoldiers,
    required bool hasSoldierPhase,
    required int timerMinutes,
    required int goldReward,
    required bool isCompleted,
    required bool isVictory,
    required bool isDefeated,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    required DateTime revealAt,
    int? avatarLevelAtActivation,
    DateTime? timerEndTime,
  }) = _AdventureQuestDto;

  factory AdventureQuestDto.fromJson(Map<String, Object?> json) =>
      _$AdventureQuestDtoFromJson(json);
}
