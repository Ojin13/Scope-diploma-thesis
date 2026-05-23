import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/domain/data/adventure_quest_flavor_pool.dart';
import 'package:scope/features/adventure_board/domain/data/adventure_quest_template_registry.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest_template.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_monster_repository.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart';
import 'package:scope/features/adventure_board/domain/services/squad_generation_service.dart';
import 'package:scope/features/adventure_board/domain/usecases/notification/cancel_quest_notification_usecase.dart';
import 'package:scope/features/adventure_board/domain/usecases/notification/schedule_quest_notification_usecase.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@visibleForTesting
const int initialQuestCount = 4;

const double goldPerMinute = 2;
const int minGoldReward = 15;
// multi-phase quests reward more to match the longer time investment
const double multiPhaseTierGoldMultiplier = 1.5;
// quest gold grows slower than item prices (5%) so shops stay meaningful
const double questGoldGrowthRate = 1.03;

@visibleForTesting
const int bonusQuestDelayMinMinutes = 5;

@visibleForTesting
const int bonusQuestDelayMaxMinutes = 20;

const String questImageBasePath = 'lib/app/assets/images/quests/';
const List<String> questImageNames = [
  'beach_quest.png',
  'burned_city_quest.png',
  'city_sewer_quest.png',
  'desert_quest.png',
  'elven_ruins_quest.png',
  'farm_quest.png',
  'goblin_camp_quest.png',
  'jungle_quest.png',
  'mines_quest.png',
  'snow_quest.png',
];

List<String> get questImagePaths =>
    questImageNames.map((n) => '$questImageBasePath$n').toList();

@lazySingleton
class DailyQuestService {
  DailyQuestService(
    this._questRepository,
    this._monsterRepository,
    this._userRepository,
    this._squadGenerationService,
    this._scheduleQuestNotificationUseCase,
    this._cancelQuestNotificationUseCase,
    this._analyticsService,
  );

  final AdventureQuestRepository _questRepository;
  final AdventureQuestMonsterRepository _monsterRepository;
  final UserRepository _userRepository;
  final SquadGenerationService _squadGenerationService;
  final ScheduleQuestNotificationUseCase _scheduleQuestNotificationUseCase;
  final CancelQuestNotificationUseCase _cancelQuestNotificationUseCase;
  final AnalyticsService _analyticsService;

  Result<Stream<List<AdventureQuest>>> get questsStream =>
      _questRepository.getStream();

  // safe to call many times, a no-op when today's batch already exists
  Future<Result<void>> ensureTodaysQuestsExist() async {
    try {
      final snapshotResult = await _questRepository.getSnapshot();
      switch (snapshotResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to get adventure quest snapshot',
            message,
          );
          return Failure(message);
        case Success(:final value):
          final today = MockableDate.localNow();
          final nonDeletedQuests = value
              .where((quest) => !quest.isDeleted)
              .toList();

          if (nonDeletedQuests.isNotEmpty &&
              nonDeletedQuests.first.createdAt.isSameDay(today)) {
            return const Success(null);
          }

          // wipe yesterday's quests plus their monsters
          for (final oldQuest in nonDeletedQuests) {
            if (oldQuest.isActive) {
              await _cancelQuestNotificationUseCase(oldQuest);
            }
            await _monsterRepository.deleteByQuestId(oldQuest.id);
            await _questRepository.delete(oldQuest.id);
          }

          return _generateInitialQuests();
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to ensure daily quests exist';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<Result<AdventureQuest>> activateQuest(AdventureQuest quest) async {
    final hasActive = await hasActiveQuest();
    switch (hasActive) {
      case Failure(:final message):
        return Failure(message);
      case Success(:final value):
        if (value) {
          const msg = 'Another quest is already active';
          LoggerService.logWarning(msg);
          return const Failure(msg);
        }
    }

    final avatarInfo = await _getAvatarInfo();

    final updatedQuest = quest.copyWith(
      timerEndTime: MockableDate.utcNow().add(
        kDebugMode
            ? const Duration(seconds: 5)
            : Duration(minutes: quest.timerMinutes),
      ),
      avatarLevelAtActivation: avatarInfo.level,
      updatedAtUtc: MockableDate.utcNow(),
    );
    final result = await _questRepository.update(updatedQuest);
    if (result is Success<AdventureQuest>) {
      await _scheduleQuestNotificationUseCase(result.value);
      unawaited(
        _analyticsService.logEvent(
          AnalyticsEvent.questAccepted(
            hasSoldierPhase: quest.hasSoldierPhase,
          ),
        ),
      );
    }
    return result;
  }

  // defeat leaves quest open for retry, victory closes it
  Future<Result<AdventureQuest>> markQuestCompleted({
    required AdventureQuest quest,
    required bool isVictory,
  }) async {
    final updatedQuest = quest.copyWith(
      isCompleted: isVictory,
      isVictory: isVictory,
      isDefeated: !isVictory,
      updatedAtUtc: MockableDate.utcNow(),
    );
    return _questRepository.update(updatedQuest);
  }

  // call after any quest victory, including a retry victory
  Future<Result<void>> generateBonusQuestIfEligible() async {
    try {
      final snapshotResult = await _questRepository.getSnapshot();
      switch (snapshotResult) {
        case Failure(:final message):
          return Failure(message);
        case Success(:final value):
          final today = MockableDate.localNow();
          final todaysQuests = value
              .where((q) => !q.isDeleted && q.createdAt.isSameDay(today))
              .toList();

          // every quest today must be a victory before a bonus unlocks
          final allWon =
              todaysQuests.isNotEmpty &&
              todaysQuests.every((q) => q.isCompleted && q.isVictory);

          final wonCount = todaysQuests
              .where((q) => q.isCompleted && q.isVictory)
              .length;
          LoggerService.logDebug(
            'Bonus quest check: $wonCount/${todaysQuests.length} quests won '
            '(eligible: $allWon)',
          );

          if (!allWon) {
            return const Success(null);
          }

          return _generateBonusQuest(todaysQuests: todaysQuests);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to check/generate bonus quest';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // returns the quest to its pre-activation state so any quest can be picked
  Future<Result<AdventureQuest>> cancelQuest(AdventureQuest quest) async {
    final updatedQuest = quest.copyWith(
      timerEndTime: null,
      updatedAtUtc: MockableDate.utcNow(),
    );
    final result = await _questRepository.updateWithNulls(updatedQuest);
    if (result is Success<AdventureQuest>) {
      await _cancelQuestNotificationUseCase(quest);
    }
    return result;
  }

  Future<Result<bool>> hasActiveQuest() async {
    final snapshotResult = await _questRepository.getSnapshot();
    switch (snapshotResult) {
      case Failure(:final message):
        return Failure(message);
      case Success(:final value):
        final hasActive = value.any(
          (quest) => !quest.isDeleted && quest.isActive,
        );
        return Success(hasActive);
    }
  }

  Future<Result<void>> _generateInitialQuests({Random? random}) async {
    final rng = random ?? Random();
    try {
      final avatarInfo = await _getAvatarInfo();
      final avatarLevel = avatarInfo.level;
      final now = MockableDate.utcNow();

      final tiers = _rollInitialTiers(rng);

      final usedFlavorIndices = <int>{};

      var createdCount = 0;
      for (var i = 0; i < initialQuestCount; i++) {
        final tier = tiers[i];
        final template = _pickTemplate(
          tier: tier,
          usedTemplateIds: {},
          rng: rng,
        );
        final flavor = _pickFlavor(
          usedIndices: usedFlavorIndices,
          rng: rng,
        );

        final quest = _buildQuest(
          template: template,
          flavor: flavor,
          tier: tier,
          avatarLevel: avatarLevel,
          revealAt: now,
          rng: rng,
        );

        final createResult = await _questRepository.create(quest);
        switch (createResult) {
          case Success():
            // roll back the quest if squad gen fails, otherwise the player
            // sees an orphan quest that would auto skip to the boss phase
            final squadResult = await _squadGenerationService
                .generateMonstersForQuest(
                  questId: quest.id,
                  avatarLevel: avatarLevel,
                  tier: tier,
                  maxSoldiers: template.maxSoldiers,
                  avatarClass: avatarInfo.avatarClass,
                  random: rng,
                );
            switch (squadResult) {
              case Success():
                createdCount++;
              case Failure(:final message):
                LoggerService.logError(
                  'Squad generation failed for quest ${quest.id}, '
                  'rolling back quest row',
                  message,
                );
                await _questRepository.delete(quest.id);
            }
          case Failure(:final message):
            LoggerService.logError(
              'Failed to create quest "${flavor.name}"',
              message,
            );
        }
      }

      LoggerService.logDebug(
        'Generated $createdCount/$initialQuestCount initial quests '
        '(level: $avatarLevel)',
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to generate initial quests';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<Result<void>> _generateBonusQuest({
    required List<AdventureQuest> todaysQuests,
    Random? random,
  }) async {
    final rng = random ?? Random();
    try {
      final avatarInfo = await _getAvatarInfo();
      final avatarLevel = avatarInfo.level;

      final usedTemplateIds = todaysQuests.map((q) => q.templateId).toSet();
      final usedFlavorIndices = <int>{};

      final tier = _rollTier(rng);
      final template = _pickTemplate(
        tier: tier,
        usedTemplateIds: usedTemplateIds,
        rng: rng,
      );
      final flavor = _pickFlavor(
        usedIndices: usedFlavorIndices,
        rng: rng,
      );

      final delayMinutes =
          bonusQuestDelayMinMinutes +
          rng.nextInt(
            bonusQuestDelayMaxMinutes - bonusQuestDelayMinMinutes + 1,
          );
      final revealAt = MockableDate.utcNow().add(
        Duration(minutes: delayMinutes),
      );

      final quest = _buildQuest(
        template: template,
        flavor: flavor,
        tier: tier,
        avatarLevel: avatarLevel,
        revealAt: revealAt,
        rng: rng,
      );

      final createResult = await _questRepository.create(quest);
      switch (createResult) {
        case Failure(:final message):
          LoggerService.logError(
            'Failed to create bonus quest "${flavor.name}"',
            message,
          );
          return Failure(message);
        case Success():
          // roll back the quest if squad gen fails, same reason as initial batch
          final squadResult = await _squadGenerationService
              .generateMonstersForQuest(
                questId: quest.id,
                avatarLevel: avatarLevel,
                tier: tier,
                maxSoldiers: template.maxSoldiers,
                avatarClass: avatarInfo.avatarClass,
                random: rng,
              );
          switch (squadResult) {
            case Failure(:final message):
              LoggerService.logError(
                'Squad generation failed for bonus quest ${quest.id}, '
                'rolling back quest row',
                message,
              );
              await _questRepository.delete(quest.id);
              return Failure(message);
            case Success():
              LoggerService.logDebug(
                'Bonus quest "${flavor.name}" generated, '
                'reveals in $delayMinutes minutes',
              );
              return const Success(null);
          }
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to generate bonus quest';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // always 2 boss-only plus 2 multi-phase, shuffled
  List<AdventureQuestTier> _rollInitialTiers(Random rng) {
    final tiers = [
      AdventureQuestTier.bossFightOnly,
      AdventureQuestTier.bossFightOnly,
      AdventureQuestTier.multiPhase,
      AdventureQuestTier.multiPhase,
    ]..shuffle(rng);
    return tiers;
  }

  AdventureQuestTier _rollTier(Random rng) {
    return rng.nextBool()
        ? AdventureQuestTier.bossFightOnly
        : AdventureQuestTier.multiPhase;
  }

  // falls back to the other tier, then to any template if both are exhausted
  AdventureQuestTemplate _pickTemplate({
    required AdventureQuestTier tier,
    required Set<String> usedTemplateIds,
    required Random rng,
  }) {
    final primaryPool = tier == AdventureQuestTier.bossFightOnly
        ? AdventureQuestTemplateRegistry.bossOnlyTemplates
        : AdventureQuestTemplateRegistry.fullBattleTemplates;

    final otherPool = tier == AdventureQuestTier.bossFightOnly
        ? AdventureQuestTemplateRegistry.fullBattleTemplates
        : AdventureQuestTemplateRegistry.bossOnlyTemplates;

    final available = primaryPool
        .where((t) => !usedTemplateIds.contains(t.templateId))
        .toList();
    if (available.isNotEmpty) {
      return available[rng.nextInt(available.length)];
    }

    final otherAvailable = otherPool
        .where((t) => !usedTemplateIds.contains(t.templateId))
        .toList();
    if (otherAvailable.isNotEmpty) {
      return otherAvailable[rng.nextInt(otherAvailable.length)];
    }

    const allTemplates = AdventureQuestTemplateRegistry.all;
    return allTemplates[rng.nextInt(allTemplates.length)];
  }

  QuestFlavor _pickFlavor({
    required Set<int> usedIndices,
    required Random rng,
  }) {
    const pool = AdventureQuestFlavorPool.all;

    final available = <int>[
      for (var i = 0; i < pool.length; i++)
        if (!usedIndices.contains(i)) i,
    ];

    // 100 flavors and a handful of quests per day, this should always hit
    final index = available.isNotEmpty
        ? available[rng.nextInt(available.length)]
        : rng.nextInt(pool.length);

    usedIndices.add(index);
    return pool[index];
  }

  AdventureQuest _buildQuest({
    required AdventureQuestTemplate template,
    required QuestFlavor flavor,
    required AdventureQuestTier tier,
    required int avatarLevel,
    required DateTime revealAt,
    required Random rng,
  }) {
    final timerMinutes =
        template.timerMinutesMin +
        rng.nextInt(template.timerMinutesMax - template.timerMinutesMin + 1);

    final tierMultiplier = tier == AdventureQuestTier.multiPhase
        ? multiPhaseTierGoldMultiplier
        : 1.0;
    final levelScaling = pow(questGoldGrowthRate, avatarLevel - 1);
    final finalGold = max(
      minGoldReward,
      (timerMinutes * goldPerMinute * tierMultiplier * levelScaling).round(),
    );

    final imageIndex = template.journeyImageIndex % questImageNames.length;
    final journeyImagePath =
        '$questImageBasePath${questImageNames[imageIndex]}';

    return AdventureQuest(
      id: createUuid(),
      name: flavor.name,
      description: flavor.description,
      templateId: template.templateId,
      journeyImagePath: journeyImagePath,
      tier: tier,
      maxSoldiers: template.maxSoldiers,
      hasSoldierPhase: template.hasSoldierPhase,
      timerMinutes: timerMinutes,
      goldReward: finalGold,
      isCompleted: false,
      isVictory: false,
      isDefeated: false,
      isDeleted: false,
      revealAt: revealAt,
    );
  }

  Future<({int level, AvatarClass? avatarClass})> _getAvatarInfo() async {
    final userResult = await _userRepository.getCurrentUser();
    switch (userResult) {
      case Failure(:final message):
        LoggerService.logWarning(
          'Failed to get user for quest generation, defaulting to level 1: '
          '$message',
        );
        return (level: 1, avatarClass: null);
      case Success(:final value):
        if (value == null) {
          LoggerService.logWarning(
            'No current user found for quest generation, '
            'defaulting to level 1',
          );
          return (level: 1, avatarClass: null);
        }
        return (
          level: AvatarStatsService.calculateLevel(value),
          avatarClass: value.avatarClass,
        );
    }
  }
}
