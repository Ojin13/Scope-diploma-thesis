import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/idempotency_key_builder.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/services/daily_quest_service.dart';
import 'package:scope/features/adventure_board/domain/usecases/dto/complete_adventure_quest_dto.dart';
import 'package:scope/features/battle/domain/models/battle_rewards.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/services/item_generation_service.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template_registry.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// drop chance starts at 100% at level 1 and decays to 30% by level 12+
@visibleForTesting
double itemDropChance(int avatarLevel) =>
    max(0.30, 1.00 - (avatarLevel - 1) * 0.0667);

// flat rarity split, 60/25/10/5
@visibleForTesting
const double commonRarityChance = 0.60;
@visibleForTesting
const double rareRarityChance = 0.25;
@visibleForTesting
const double epicRarityChance = 0.10;
@visibleForTesting
const double legendaryRarityChance = 0.05;

@injectable
class CompleteAdventureQuestUseCase
    implements UseCase<BattleRewards, CompleteAdventureQuestDto> {
  CompleteAdventureQuestUseCase(
    this._dailyQuestService,
    this._userRepository,
    this._itemGenerationService,
    this._itemInstanceRepository,
    this._inventoryRepository,
    this._completeChecklistItemUseCase,
    this._userEventQueuer,
    this._analyticsService,
  );

  final DailyQuestService _dailyQuestService;
  final UserRepository _userRepository;
  final ItemGenerationService _itemGenerationService;
  final ItemInstanceRepository _itemInstanceRepository;
  final InventoryRepository _inventoryRepository;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;
  final UserEventQueuer _userEventQueuer;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<BattleRewards>> call(
    CompleteAdventureQuestDto dto,
  ) async {
    LoggerService.logDebug(
      'CompleteAdventureQuestUseCase: completing quest '
      'questId=${dto.quest.id} victory=${dto.isVictory}',
    );
    try {
      if (!dto.isVictory) {
        // defeat leaves the quest open for retry, no rewards
        await _dailyQuestService.markQuestCompleted(
          quest: dto.quest,
          isVictory: false,
        );
        unawaited(
          _analyticsService.logEvent(
            const AnalyticsEvent.battleCompleted(
              source: EventBattleSource.quest,
              result: EventBattleResult.defeat,
              itemDropped: false,
            ),
          ),
        );
        return const Success(BattleRewards.empty);
      }

      final markResult = await _dailyQuestService.markQuestCompleted(
        quest: dto.quest,
        isVictory: true,
      );
      switch (markResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to mark quest "${dto.quest.name}" as completed',
            message,
          );
          return Failure(message);
        case Success():
          break;
      }

      final goldResult = await _userRepository.grantGold(
        dto.quest.goldReward,
      );
      switch (goldResult) {
        case Failure(:final message):
          LoggerService.logErrorToCrashlytics(
            message: 'Failed to grant gold for adventure quest: $message',
          );
          return Failure(message);
        case Success():
          await _userEventQueuer.queueGrantRewardEvent(
            goldAmount: dto.quest.goldReward,
            expAmount: 0,
            reason: RewardReason.questCompletion,
            idempotencyKey: IdempotencyKeyBuilder.questCompletion(dto.quest.id),
          );
      }

      final droppedItem = await _rollItemDrop(dto.quest);

      LoggerService.logDebug(
        'Adventure quest "${dto.quest.name}" completed: '
        'gold=${dto.quest.goldReward}, '
        'item=${droppedItem?.name ?? "none"}',
      );

      unawaited(
        _completeChecklistItemUseCase(
          ChecklistItemType.completeFirstAdventureQuest,
        ),
      );

      unawaited(_dailyQuestService.generateBonusQuestIfEligible());

      unawaited(
        _analyticsService.logEvent(
          AnalyticsEvent.battleCompleted(
            source: EventBattleSource.quest,
            result: EventBattleResult.victory,
            itemDropped: droppedItem != null,
          ),
        ),
      );

      return Success(
        BattleRewards(
          goldEarned: dto.quest.goldReward,
          droppedItem: droppedItem,
        ),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to complete adventure quest';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  Future<ItemInstance?> _rollItemDrop(AdventureQuest quest) async {
    final avatarLevel = await _getAvatarLevel();
    final dropChance = itemDropChance(avatarLevel);

    final rng = Random();
    if (rng.nextDouble() >= dropChance) {
      return null;
    }

    const templates = ItemTemplateRegistry.all;
    if (templates.isEmpty) {
      return null;
    }
    final template = templates[rng.nextInt(templates.length)];

    final ItemRarity rarity;
    final roll = rng.nextDouble();
    if (roll < legendaryRarityChance) {
      rarity = ItemRarity.legendary;
    } else if (roll < legendaryRarityChance + epicRarityChance) {
      rarity = ItemRarity.epic;
    } else if (roll <
        legendaryRarityChance + epicRarityChance + rareRarityChance) {
      rarity = ItemRarity.rare;
    } else {
      rarity = ItemRarity.common;
    }

    final item = _itemGenerationService.generate(
      template: template,
      level: avatarLevel,
      rarity: rarity,
    );

    final createResult = await _itemInstanceRepository.create(item);
    switch (createResult) {
      case Failure(:final message):
        LoggerService.logErrorToCrashlytics(
          message: 'Failed to persist dropped item: $message',
        );
        return null;
      case Success():
        break;
    }

    final inventoryEntry = InventoryEntry(
      id: createUuid(),
      itemId: item.id,
      isDeleted: false,
    );
    final inventoryResult = await _inventoryRepository.create(inventoryEntry);
    switch (inventoryResult) {
      case Failure(:final message):
        LoggerService.logErrorToCrashlytics(
          message: 'Failed to add dropped item to inventory: $message',
        );
        return null;
      case Success():
        LoggerService.logDebug(
          'Quest drop persisted: questId=${quest.id} '
          'templateId=${template.templateId} rarity=${rarity.name} '
          'itemInstanceId=${item.id} inventoryEntryId=${inventoryEntry.id}',
        );
        return item;
    }
  }

  Future<int> _getAvatarLevel() async {
    final userResult = await _userRepository.getCurrentUser();
    switch (userResult) {
      case Failure():
        return 1;
      case Success(:final value):
        if (value == null) {
          return 1;
        }
        return AvatarStatsService.calculateLevel(value);
    }
  }
}
