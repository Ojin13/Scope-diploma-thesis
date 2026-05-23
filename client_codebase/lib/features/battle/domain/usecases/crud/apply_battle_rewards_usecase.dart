import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_rewards.dart';
import 'package:scope/features/battle/domain/usecases/crud/record_dungeon_fight_usecase.dart';
import 'package:scope/features/battle/domain/usecases/dto/battle_rewards_dto.dart';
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

@visibleForTesting
const double dungeonRareRarityChance = 0.60;
@visibleForTesting
const double dungeonEpicRarityChance = 0.30;
@visibleForTesting
const double dungeonLegendaryRarityChance = 0.10;

// Persists side effects after a dungeon battle ends: records the fight result, logs
// analytics, grants gold and rolls item loot on victory. On defeat, only the fight record
// and analytics are logged - no rewards.
@injectable
class ApplyBattleRewardsUseCase
    implements UseCase<BattleRewards, BattleRewardsDto> {
  ApplyBattleRewardsUseCase(
    this._analyticsService,
    this._recordDungeonFightUseCase,
    this._userRepository,
    this._userEventQueuer,
    this._itemGenerationService,
    this._itemInstanceRepository,
    this._inventoryRepository,
  );

  final AnalyticsService _analyticsService;
  final RecordDungeonFightUseCase _recordDungeonFightUseCase;
  final UserRepository _userRepository;
  final UserEventQueuer _userEventQueuer;
  final ItemGenerationService _itemGenerationService;
  final ItemInstanceRepository _itemInstanceRepository;
  final InventoryRepository _inventoryRepository;

  @visibleForTesting
  static const int dungeonBaseGold = 150;

  @visibleForTesting
  static const double dungeonGoldGrowthRate = 1.03;

  @override
  Future<Result<BattleRewards>> call(BattleRewardsDto dto) async {
    LoggerService.logDebug(
      'ApplyBattleRewardsUseCase: applying rewards dungeonId=${dto.dungeonId} '
      'outcome=${dto.outcome.result.name}',
    );
    try {
      final isVictory = dto.outcome.result == BattleResult.victory;

      final recordResult = await _recordDungeonFightUseCase(
        dungeonId: dto.dungeonId,
        isVictory: isVictory,
      );

      if (recordResult is Failure) {
        LoggerService.logError(
          'Failed to record dungeon fight for dungeon ${dto.dungeonId}',
        );
      }

      if (!isVictory) {
        unawaited(
          _analyticsService.logEvent(
            const AnalyticsEvent.battleCompleted(
              source: EventBattleSource.dungeon,
              result: EventBattleResult.defeat,
              itemDropped: false,
            ),
          ),
        );
        return const Success(BattleRewards.empty);
      }

      final avatarLevel = await _getAvatarLevel();
      final levelScaling = pow(dungeonGoldGrowthRate, avatarLevel - 1);
      final goldReward = (dungeonBaseGold * levelScaling).round();

      await _userRepository.grantGold(goldReward);
      await _userEventQueuer.queueGrantRewardEvent(
        goldAmount: goldReward,
        expAmount: 0,
        reason: RewardReason.dungeonVictory,
      );

      final droppedItem = await _rollDungeonItemDrop(avatarLevel);

      LoggerService.logDebug(
        'Dungeon victory rewards: gold=$goldReward '
        '(base=$dungeonBaseGold, level=$avatarLevel), '
        'item=${droppedItem?.name ?? "none"}',
      );

      unawaited(
        _analyticsService.logEvent(
          AnalyticsEvent.battleCompleted(
            source: EventBattleSource.dungeon,
            result: EventBattleResult.victory,
            itemDropped: droppedItem != null,
          ),
        ),
      );

      return Success(
        BattleRewards(
          goldEarned: goldReward,
          droppedItem: droppedItem,
        ),
      );
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to apply battle rewards';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  // Rolls a dungeon item drop (100% drop rate, minimum rare rarity). Rarity distribution: 60%
  // rare, 30% epic, 10% legendary.
  Future<ItemInstance?> _rollDungeonItemDrop(int avatarLevel) async {
    const templates = ItemTemplateRegistry.all;
    if (templates.isEmpty) {
      return null;
    }

    final rng = Random();
    final template = templates[rng.nextInt(templates.length)];

    final ItemRarity rarity;
    final roll = rng.nextDouble();
    if (roll < dungeonLegendaryRarityChance) {
      rarity = ItemRarity.legendary;
    } else if (roll < dungeonLegendaryRarityChance + dungeonEpicRarityChance) {
      rarity = ItemRarity.epic;
    } else {
      rarity = ItemRarity.rare;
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
          message: 'Failed to persist dungeon item drop: $message',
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
          message: 'Failed to add dungeon item drop to inventory: $message',
        );
        return null;
      case Success():
        return item;
    }
  }

  Future<int> _getAvatarLevel() async {
    final userResult = await _userRepository.getCurrentUser();
    return switch (userResult) {
      Success(:final value) when value != null =>
        AvatarStatsService.calculateLevel(value),
      _ => 1,
    };
  }
}
