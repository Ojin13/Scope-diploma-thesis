import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/widgets.dart';
import 'package:scope_core/services/analytics/analytics_config.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_provider.dart';

class FirebaseAnalyticsProvider implements AnalyticsProvider {
  FirebaseAnalyticsProvider() : _analytics = FirebaseAnalytics.instance;

  final FirebaseAnalytics _analytics;
  late final ScreenNameExtractor _nameExtractor;

  @override
  Future<void> initialize(AnalyticsConfig config) async {
    // Firebase tracks sessions automatically, we just set the timeout.
    await _analytics.setSessionTimeoutDuration(
      Duration(minutes: config.sessionTimeoutMinutes),
    );

    // Firebase auto-captures app_version, operating_system, etc. Setting
    // them here would duplicate those and risk colliding with reserved
    // param names. environment is the one extra dimension we want.
    await _analytics.setDefaultEventParameters({
      AnalyticsConstants.paramEnvironment: config.environment,
    });

    _nameExtractor = (settings) => settings.name;
  }

  @override
  Future<void> logEvent(AnalyticsEvent event) async {
    // All names and params come from constants and enums, so no validation
    // needed here. Add AnalyticsValidator if we ever include dynamic values
    // that could exceed Firebase limits (40 chars for names, 100 for strings).

    switch (event) {
      case LoginEvent(:final method):
        await _analytics.logLogin(loginMethod: method.name);

      case SignUpEvent(:final method):
        await _analytics.logSignUp(signUpMethod: method.name);

      case SignOutEvent():
        await _analytics.logEvent(name: AnalyticsConstants.signOut);

      case AccountLinkedEvent(:final previousMethod, :final newMethod):
        await _analytics.logEvent(
          name: AnalyticsConstants.accountLinked,
          parameters: {
            AnalyticsConstants.paramPreviousMethod: previousMethod.name,
            AnalyticsConstants.paramNewMethod: newMethod.name,
          },
        );

      case HabitCompletionLoggedEvent(
        :final streakDays,
        :final isPast,
        :final habitCategory,
        :final isBadHabit,
      ):
        await _analytics.logEvent(
          name: AnalyticsConstants.habitCompletionLogged,
          parameters: {
            AnalyticsConstants.paramStreakDays: streakDays,
            AnalyticsConstants.paramIsPast: isPast,
            AnalyticsConstants.paramHabitCategory: habitCategory.name,
            AnalyticsConstants.paramIsBadHabit: isBadHabit,
          },
        );

      case HabitCreatedEvent(
        :final hasPremade,
        :final category,
        :final isBadHabit,
        :final goalIntervalType,
      ):
        await _analytics.logEvent(
          name: AnalyticsConstants.habitCreated,
          parameters: {
            AnalyticsConstants.paramHasPremade: hasPremade,
            AnalyticsConstants.paramHabitCategory: category.name,
            AnalyticsConstants.paramIsBadHabit: isBadHabit,
            AnalyticsConstants.paramGoalIntervalType: goalIntervalType.name,
          },
        );

      case HabitDeletedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.habitDeleted,
        );

      case HabitArchivedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.habitArchived,
        );

      case TaskCompletedEvent(:final hadSubtasks, :final linkedToGoal):
        await _analytics.logEvent(
          name: AnalyticsConstants.taskCompleted,
          parameters: {
            AnalyticsConstants.paramHadSubtasks: hadSubtasks,
            AnalyticsConstants.paramLinkedToGoal: linkedToGoal,
          },
        );

      case TaskCreatedEvent(
        :final linkedToProject,
        :final linkedToGoal,
      ):
        await _analytics.logEvent(
          name: AnalyticsConstants.taskCreated,
          parameters: {
            AnalyticsConstants.paramLinkedToProject: linkedToProject,
            AnalyticsConstants.paramLinkedToGoal: linkedToGoal,
          },
        );

      case TaskDeletedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.taskDeleted,
        );

      case GoalCompletedEvent(:final hadSubGoals, :final daysToComplete):
        await _analytics.logEvent(
          name: AnalyticsConstants.goalCompleted,
          parameters: {
            AnalyticsConstants.paramHadSubGoals: hadSubGoals,
            AnalyticsConstants.paramDaysToComplete: daysToComplete,
          },
        );

      case GoalCreatedEvent(:final category, :final timePeriodType):
        await _analytics.logEvent(
          name: AnalyticsConstants.goalCreated,
          parameters: {
            if (category != null)
              AnalyticsConstants.paramGoalCategory: category.name,
            AnalyticsConstants.paramTimePeriodType: timePeriodType.name,
          },
        );

      case PremadeGoalStartedEvent(
        :final premadeGoalId,
        :final category,
        :final timePeriodType,
      ):
        await _analytics.logEvent(
          name: AnalyticsConstants.premadeGoalStarted,
          parameters: {
            AnalyticsConstants.paramPremadeId: premadeGoalId,
            if (category != null)
              AnalyticsConstants.paramGoalCategory: category.name,
            AnalyticsConstants.paramTimePeriodType: timePeriodType.name,
          },
        );

      case PremadeSubGoalUnlockedEvent(:final timePeriodType):
        await _analytics.logEvent(
          name: AnalyticsConstants.premadeSubGoalUnlocked,
          parameters: {
            AnalyticsConstants.paramTimePeriodType: timePeriodType.name,
          },
        );

      case GoalDeletedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.goalDeleted,
        );

      case GoldSpentEvent(:final amount, :final purpose):
        await _analytics.logEvent(
          name: AnalyticsConstants.goldSpent,
          parameters: {
            AnalyticsConstants.paramAmount: amount,
            AnalyticsConstants.paramPurpose: purpose.name,
          },
        );

      case HabitStreakAchievedEvent(:final streakDays):
        await _analytics.logEvent(
          name: AnalyticsConstants.habitStreakAchieved,
          parameters: {
            AnalyticsConstants.paramStreakDays: streakDays,
          },
        );

      case PremadeHabitAdoptedEvent(:final premadeId):
        await _analytics.logEvent(
          name: AnalyticsConstants.premadeHabitAdopted,
          parameters: {
            AnalyticsConstants.paramPremadeId: premadeId,
          },
        );

      case ProjectCreatedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.projectCreated,
        );

      case JournalEntryCreatedEvent(:final guidedPromptId):
        await _analytics.logEvent(
          name: AnalyticsConstants.journalEntryCreated,
          parameters: {
            if (guidedPromptId != null)
              AnalyticsConstants.paramGuidedPromptId: guidedPromptId,
          },
        );

      case SoldierStatsAllocatedEvent(:final pointsSpent):
        await _analytics.logEvent(
          name: AnalyticsConstants.soldierStatsAllocated,
          parameters: {
            AnalyticsConstants.paramPointsSpent: pointsSpent,
          },
        );

      case AvatarStatsAllocatedEvent(:final pointsSpent):
        await _analytics.logEvent(
          name: AnalyticsConstants.avatarStatsAllocated,
          parameters: {
            AnalyticsConstants.paramPointsSpent: pointsSpent,
          },
        );

      case AvatarClassSelectedEvent(:final avatarClass):
        await _analytics.logEvent(
          name: AnalyticsConstants.avatarClassSelected,
          parameters: {
            AnalyticsConstants.paramAvatarClass: avatarClass,
          },
        );

      case QuestAcceptedEvent(:final hasSoldierPhase):
        await _analytics.logEvent(
          name: AnalyticsConstants.questAccepted,
          parameters: {
            AnalyticsConstants.paramHasSoldierPhase: hasSoldierPhase,
          },
        );

      case BattleStartedEvent(
        :final source,
        :final squadSize,
        :final avatarLevel,
      ):
        await _analytics.logEvent(
          name: AnalyticsConstants.battleStarted,
          parameters: {
            AnalyticsConstants.paramBattleSource: source.name,
            AnalyticsConstants.paramSquadSize: squadSize,
            AnalyticsConstants.paramAvatarLevel: avatarLevel,
          },
        );

      case BattleCompletedEvent(
        :final source,
        :final result,
        :final itemDropped,
      ):
        await _analytics.logEvent(
          name: AnalyticsConstants.battleCompleted,
          parameters: {
            AnalyticsConstants.paramBattleSource: source.name,
            AnalyticsConstants.paramBattleResult: result.name,
            AnalyticsConstants.paramItemDropped: itemDropped,
          },
        );

      case PasswordResetRequestedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.passwordResetRequested,
        );

      case PasswordChangedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.passwordChanged,
        );

      case EncryptionKeyTransferredEvent(:final method):
        await _analytics.logEvent(
          name: AnalyticsConstants.encryptionKeyTransferred,
          parameters: {
            AnalyticsConstants.paramTransferMethod: method.name,
          },
        );

      case AccountDeletedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.accountDeleted,
        );

      case AccountResetEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.accountReset,
        );

      case RemoteResetAppliedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.remoteResetApplied,
        );

      case RemoteAccountDeletionDetectedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.remoteAccountDeletionDetected,
        );

      case ChecklistStartedEvent():
        await _analytics.logEvent(
          name: AnalyticsConstants.checklistStarted,
        );

      case ChecklistItemCompletedEvent(
        :final item,
        :final stepNumber,
        :final totalCompleted,
        :final hoursSinceAccountCreated,
      ):
        await _analytics.logEvent(
          name: AnalyticsConstants.checklistItemCompleted,
          parameters: {
            AnalyticsConstants.paramChecklistItem: item.name,
            AnalyticsConstants.paramStepNumber: stepNumber,
            AnalyticsConstants.paramTotalCompleted: totalCompleted,
            AnalyticsConstants.paramHoursSinceAccountCreated:
                hoursSinceAccountCreated,
          },
        );

      case ChecklistCompletedEvent(:final durationHours):
        await _analytics.logEvent(
          name: AnalyticsConstants.checklistCompleted,
          parameters: {
            AnalyticsConstants.paramDurationHours: durationHours,
          },
        );

      case ShopItemPurchasedEvent(:final rarity, :final price):
        await _analytics.logEvent(
          name: AnalyticsConstants.shopItemPurchased,
          parameters: {
            AnalyticsConstants.paramItemRarity: rarity.name,
            AnalyticsConstants.paramPrice: price,
          },
        );

      case InsufficientGoldEvent(:final requiredAmount, :final currentAmount):
        await _analytics.logEvent(
          name: AnalyticsConstants.insufficientGold,
          parameters: {
            AnalyticsConstants.paramRequiredAmount: requiredAmount,
            AnalyticsConstants.paramCurrentAmount: currentAmount,
          },
        );

      case ItemEquippedEvent(:final slot, :final rarity):
        await _analytics.logEvent(
          name: AnalyticsConstants.itemEquipped,
          parameters: {
            AnalyticsConstants.paramEquipmentSlot: slot.name,
            AnalyticsConstants.paramItemRarity: rarity.name,
          },
        );

      case AchievementUnlockedEvent(:final achievementId, :final category):
        await _analytics.logEvent(
          name: AnalyticsConstants.achievementUnlocked,
          parameters: {
            AnalyticsConstants.paramAchievementId: achievementId,
            AnalyticsConstants.paramAchievementCategory: category.name,
          },
        );
    }
  }

  @override
  Future<void> setUserId(String? userId) async {
    await _analytics.setUserId(id: userId);
  }

  @override
  Future<void> setUserProperty({
    required String name,
    required String? value,
  }) async {
    await _analytics.setUserProperty(name: name, value: value);
  }

  @override
  Future<void> setCollectionEnabled({required bool enabled}) async {
    await _analytics.setAnalyticsCollectionEnabled(enabled);
  }

  @override
  Future<void> resetData() async {
    await _analytics.resetAnalyticsData();
  }

  @override
  NavigatorObserver createObserver() => FirebaseAnalyticsObserver(
    analytics: _analytics,
    nameExtractor: _nameExtractor,
  );
}
