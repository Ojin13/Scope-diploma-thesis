import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/app/services/idempotency_key_builder.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/achievements/domain/models/user_achievement.dart';
import 'package:scope/features/achievements/domain/repository/achievement_definition_repository.dart';
import 'package:scope/features/achievements/domain/repository/user_achievement_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_core/utils/uuid_util.dart';

@injectable
class AchievementCheckService {
  AchievementCheckService(
    this._userAchievementRepository,
    this._achievementDefinitionRepository,
    this._userRepository,
    this._checkers,
    this._userEventQueuer,
    this._analyticsService,
  );

  final UserAchievementRepository _userAchievementRepository;
  final AchievementDefinitionRepository _achievementDefinitionRepository;
  final UserRepository _userRepository;
  final List<AchievementChecker> _checkers;
  final UserEventQueuer _userEventQueuer;
  final AnalyticsService _analyticsService;

  Future<List<AchievementDefinition>> checkAchievements(
    AchievementTrigger trigger,
  ) async {
    final unlockedDefinitions = <AchievementDefinition>[];

    final relevantCheckers = _checkers.where(
      (checker) => checker.triggerType == trigger.type,
    );

    for (final checker in relevantCheckers) {
      if (checker.evaluate(trigger)) {
        final definition = await _checkAndUnlock(checker.definitionId);
        if (definition != null) {
          unlockedDefinitions.add(definition);
        }
      }
    }

    return unlockedDefinitions;
  }

  Future<AchievementDefinition?> _checkAndUnlock(String definitionId) async {
    try {
      final hasBeenUnlockedResult = await _userAchievementRepository
          .hasBeenUnlocked(definitionId);
      switch (hasBeenUnlockedResult) {
        case Success(:final value):
          if (value) {
            return null;
          }
        case Failure():
          return null;
      }

      final userAchievement = UserAchievement(
        id: createUuid(),
        achievementDefinitionId: definitionId,
        achievedAt: MockableDate.localNow(),
        isDeleted: false,
      );

      final createResult = await _userAchievementRepository.create(
        userAchievement,
      );
      if (createResult is Failure) {
        LoggerService.logError(
          'Failed to create user achievement for $definitionId',
          Exception((createResult as Failure).message),
          StackTrace.current,
        );
        return null;
      }

      final definitionResult = await _achievementDefinitionRepository.getById(
        definitionId,
      );
      final definition = switch (definitionResult) {
        Success(:final value) => value,
        Failure() => null,
      };

      if (definition != null &&
          (definition.goldReward > 0 || definition.expReward > 0)) {
        if (definition.goldReward > 0) {
          final grantGoldResult = await _userRepository.grantGold(
            definition.goldReward,
          );
          if (grantGoldResult is Failure) {
            LoggerService.logError(
              'Failed to grant gold for achievement $definitionId',
              Exception((grantGoldResult as Failure).message),
              StackTrace.current,
            );
          }
        }

        if (definition.expReward > 0) {
          final grantExpResult = await _userRepository.grantExp(
            definition.expReward,
          );
          if (grantExpResult is Failure) {
            LoggerService.logError(
              'Failed to grant XP for achievement $definitionId',
              Exception((grantExpResult as Failure).message),
              StackTrace.current,
            );
          }
        }

        await _userEventQueuer.queueGrantRewardEvent(
          goldAmount: definition.goldReward,
          expAmount: definition.expReward,
          reason: RewardReason.achievementCompletion,
          idempotencyKey: IdempotencyKeyBuilder.achievementCompletion(
            definitionId,
          ),
        );
      }

      if (definition != null) {
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.achievementUnlocked(
              achievementId: definition.id,
              category: definition.category,
            ),
          ),
        );
      }

      return definition;
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to check and unlock achievement $definitionId',
        e,
        stackTrace,
      );
      return null;
    }
  }
}
