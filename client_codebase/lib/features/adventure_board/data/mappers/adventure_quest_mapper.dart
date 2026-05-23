import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/adventure_board/adventure_quest_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class AdventureQuestMapper {
  static Future<AdventureQuest> toDomain(
    AdventureQuestsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain();
  }

  static Future<AdventureQuestsTableData> toEntity(
    AdventureQuest domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(needsSync: needsSync);
  }

  static AdventureQuestDto toDto(AdventureQuest domain) {
    return AdventureQuestDto(
      id: domain.id,
      name: domain.name,
      description: domain.description,
      templateId: domain.templateId,
      journeyImagePath: domain.journeyImagePath,
      tier: domain.tier,
      maxSoldiers: domain.maxSoldiers,
      hasSoldierPhase: domain.hasSoldierPhase,
      timerMinutes: domain.timerMinutes,
      avatarLevelAtActivation: domain.avatarLevelAtActivation,
      timerEndTime: domain.timerEndTime?.toUtc(),
      goldReward: domain.goldReward,
      isCompleted: domain.isCompleted,
      isVictory: domain.isVictory,
      isDefeated: domain.isDefeated,
      createdAt: domain.createdAt.toUtc(),
      updatedAt: domain.updatedAtUtc.toUtc(),
      isDeleted: domain.isDeleted,
      revealAt: domain.revealAt.toUtc(),
    );
  }

  static AdventureQuest fromDto(AdventureQuestDto dto) {
    return AdventureQuest(
      id: dto.id,
      name: dto.name,
      description: dto.description,
      templateId: dto.templateId,
      journeyImagePath: dto.journeyImagePath,
      tier: dto.tier,
      maxSoldiers: dto.maxSoldiers,
      hasSoldierPhase: dto.hasSoldierPhase,
      timerMinutes: dto.timerMinutes,
      avatarLevelAtActivation: dto.avatarLevelAtActivation,
      timerEndTime: dto.timerEndTime?.toLocal(),
      goldReward: dto.goldReward,
      isCompleted: dto.isCompleted,
      isVictory: dto.isVictory,
      isDefeated: dto.isDefeated,
      isDeleted: dto.isDeleted,
      revealAt: dto.revealAt.toLocal(),
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
    );
  }
}

extension AdventureQuestsTableDataX on AdventureQuestsTableData {
  AdventureQuest toDomain() {
    return AdventureQuest(
      id: id,
      name: name,
      description: description,
      templateId: templateId,
      journeyImagePath: journeyImagePath,
      tier: tier,
      maxSoldiers: maxSoldiers,
      hasSoldierPhase: hasSoldierPhase,
      timerMinutes: timerMinutes,
      avatarLevelAtActivation: avatarLevelAtActivation,
      timerEndTime: timerEndTime,
      goldReward: goldReward,
      isCompleted: isCompleted,
      isVictory: isVictory,
      isDefeated: isDefeated,
      isDeleted: isDeleted,
      revealAt: revealAt,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension AdventureQuestX on AdventureQuest {
  AdventureQuestsTableData toEntity({bool needsSync = true}) {
    return AdventureQuestsTableData(
      id: id,
      name: name,
      description: description,
      templateId: templateId,
      journeyImagePath: journeyImagePath,
      tier: tier,
      maxSoldiers: maxSoldiers,
      hasSoldierPhase: hasSoldierPhase,
      timerMinutes: timerMinutes,
      avatarLevelAtActivation: avatarLevelAtActivation,
      timerEndTime: timerEndTime,
      goldReward: goldReward,
      isCompleted: isCompleted,
      isVictory: isVictory,
      isDefeated: isDefeated,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      revealAt: revealAt,
      needsSync: needsSync,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
    );
  }
}
