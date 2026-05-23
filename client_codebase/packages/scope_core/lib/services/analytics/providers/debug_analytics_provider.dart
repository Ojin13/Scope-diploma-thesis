import 'package:flutter/widgets.dart';
import 'package:scope_core/services/analytics/analytics_config.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_provider.dart';
import 'package:scope_core/services/logger_service.dart';

// Logs to the console instead of sending to Firebase. Used in debug
// builds so we do not pollute production data.
class DebugAnalyticsProvider implements AnalyticsProvider {
  @override
  Future<void> initialize(AnalyticsConfig config) async {
    LoggerService.logDebug(
      'DebugAnalyticsProvider initialized - events will log to console only',
    );
  }

  @override
  Future<void> logEvent(AnalyticsEvent event) async {
    final eventInfo = switch (event) {
      LoginEvent(:final method) => 'login(method: $method)',
      SignUpEvent(:final method) => 'sign_up(method: $method)',
      SignOutEvent() => '${AnalyticsConstants.signOut}()',
      AccountLinkedEvent(:final previousMethod, :final newMethod) =>
        '${AnalyticsConstants.accountLinked}(previous: $previousMethod, new: $newMethod)',
      HabitCompletionLoggedEvent(
        :final streakDays,
        :final isPast,
        :final habitCategory,
        :final isBadHabit,
      ) =>
        '${AnalyticsConstants.habitCompletionLogged}(streak: $streakDays, isPast: $isPast, category: ${habitCategory.name}, bad: $isBadHabit)',
      HabitCreatedEvent(
        :final hasPremade,
        :final category,
        :final isBadHabit,
        :final goalIntervalType,
      ) =>
        '${AnalyticsConstants.habitCreated}(hasPremade: $hasPremade, category: ${category.name}, bad: $isBadHabit, interval: ${goalIntervalType.name})',
      HabitDeletedEvent() => '${AnalyticsConstants.habitDeleted}()',
      HabitArchivedEvent() => '${AnalyticsConstants.habitArchived}()',
      TaskCompletedEvent(:final hadSubtasks, :final linkedToGoal) =>
        '${AnalyticsConstants.taskCompleted}(hadSubtasks: $hadSubtasks, linkedToGoal: $linkedToGoal)',
      TaskCreatedEvent(
        :final linkedToProject,
        :final linkedToGoal,
      ) =>
        '${AnalyticsConstants.taskCreated}(linkedToProject: $linkedToProject, linkedToGoal: $linkedToGoal)',
      TaskDeletedEvent() => '${AnalyticsConstants.taskDeleted}()',
      GoalCompletedEvent(:final hadSubGoals, :final daysToComplete) =>
        '${AnalyticsConstants.goalCompleted}(hadSubGoals: $hadSubGoals, daysToComplete: $daysToComplete)',
      GoalCreatedEvent(:final category, :final timePeriodType) =>
        '${AnalyticsConstants.goalCreated}(category: ${category?.name ?? 'none'}, period: ${timePeriodType.name})',
      PremadeGoalStartedEvent(
        :final premadeGoalId,
        :final category,
        :final timePeriodType,
      ) =>
        '${AnalyticsConstants.premadeGoalStarted}(premadeId: $premadeGoalId, category: ${category?.name ?? 'none'}, period: ${timePeriodType.name})',
      PremadeSubGoalUnlockedEvent(:final timePeriodType) =>
        '${AnalyticsConstants.premadeSubGoalUnlocked}(period: ${timePeriodType.name})',
      GoalDeletedEvent() => '${AnalyticsConstants.goalDeleted}()',
      GoldSpentEvent(:final amount, :final purpose) =>
        '${AnalyticsConstants.goldSpent}(amount: $amount, purpose: $purpose)',
      HabitStreakAchievedEvent(:final streakDays) =>
        '${AnalyticsConstants.habitStreakAchieved}(streakDays: $streakDays)',
      PremadeHabitAdoptedEvent(:final premadeId) =>
        '${AnalyticsConstants.premadeHabitAdopted}(premadeId: $premadeId)',
      ProjectCreatedEvent() => '${AnalyticsConstants.projectCreated}()',
      JournalEntryCreatedEvent(:final guidedPromptId) =>
        '${AnalyticsConstants.journalEntryCreated}(guidedPromptId: $guidedPromptId)',
      SoldierStatsAllocatedEvent(:final pointsSpent) =>
        '${AnalyticsConstants.soldierStatsAllocated}(pointsSpent: $pointsSpent)',
      AvatarStatsAllocatedEvent(:final pointsSpent) =>
        '${AnalyticsConstants.avatarStatsAllocated}(pointsSpent: $pointsSpent)',
      AvatarClassSelectedEvent(:final avatarClass) =>
        '${AnalyticsConstants.avatarClassSelected}(avatarClass: $avatarClass)',
      QuestAcceptedEvent(:final hasSoldierPhase) =>
        '${AnalyticsConstants.questAccepted}(hasSoldierPhase: $hasSoldierPhase)',
      BattleStartedEvent(
        :final source,
        :final squadSize,
        :final avatarLevel,
      ) =>
        '${AnalyticsConstants.battleStarted}(source: ${source.name}, squadSize: $squadSize, avatarLevel: $avatarLevel)',
      BattleCompletedEvent(
        :final source,
        :final result,
        :final itemDropped,
      ) =>
        '${AnalyticsConstants.battleCompleted}(source: ${source.name}, result: ${result.name}, itemDropped: $itemDropped)',
      PasswordResetRequestedEvent() =>
        '${AnalyticsConstants.passwordResetRequested}()',
      PasswordChangedEvent() => '${AnalyticsConstants.passwordChanged}()',
      EncryptionKeyTransferredEvent(:final method) =>
        '${AnalyticsConstants.encryptionKeyTransferred}(method: $method)',
      AccountDeletedEvent() => '${AnalyticsConstants.accountDeleted}()',
      AccountResetEvent() => '${AnalyticsConstants.accountReset}()',
      RemoteResetAppliedEvent() => '${AnalyticsConstants.remoteResetApplied}()',
      RemoteAccountDeletionDetectedEvent() =>
        '${AnalyticsConstants.remoteAccountDeletionDetected}()',
      ChecklistStartedEvent() => '${AnalyticsConstants.checklistStarted}()',
      ChecklistItemCompletedEvent(
        :final item,
        :final stepNumber,
        :final totalCompleted,
        :final hoursSinceAccountCreated,
      ) =>
        '${AnalyticsConstants.checklistItemCompleted}(item: ${item.name}, step: $stepNumber, totalCompleted: $totalCompleted, hours: $hoursSinceAccountCreated)',
      ChecklistCompletedEvent(:final durationHours) =>
        '${AnalyticsConstants.checklistCompleted}(durationHours: $durationHours)',
      ShopItemPurchasedEvent(:final rarity, :final price) =>
        '${AnalyticsConstants.shopItemPurchased}(rarity: ${rarity.name}, price: $price)',
      InsufficientGoldEvent(:final requiredAmount, :final currentAmount) =>
        '${AnalyticsConstants.insufficientGold}(required: $requiredAmount, current: $currentAmount)',
      ItemEquippedEvent(:final slot, :final rarity) =>
        '${AnalyticsConstants.itemEquipped}(slot: ${slot.name}, rarity: ${rarity.name})',
      AchievementUnlockedEvent(:final achievementId, :final category) =>
        '${AnalyticsConstants.achievementUnlocked}(id: $achievementId, category: ${category.name})',
    };

    LoggerService.logDebug('Analytics [DEBUG]: $eventInfo');
  }

  @override
  Future<void> setUserId(String? userId) async {
    LoggerService.logDebug('Analytics [DEBUG]: setUserId($userId)');
  }

  @override
  Future<void> setUserProperty({
    required String name,
    required String? value,
  }) async {
    LoggerService.logDebug('Analytics [DEBUG]: setUserProperty($name: $value)');
  }

  @override
  Future<void> setCollectionEnabled({required bool enabled}) async {
    LoggerService.logDebug(
      'Analytics [DEBUG]: setCollectionEnabled($enabled)',
    );
  }

  @override
  Future<void> resetData() async {
    LoggerService.logDebug('Analytics [DEBUG]: resetData()');
  }

  @override
  NavigatorObserver createObserver() => NavigatorObserver();
}
