import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/achievements/achievement_category.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/layers/data/local/tables/goals/goal_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';

part 'analytics_event.freezed.dart';

@freezed
sealed class AnalyticsEvent with _$AnalyticsEvent {
  const AnalyticsEvent._();

  const factory AnalyticsEvent.login({
    required EventAuthMethod method,
  }) = LoginEvent;

  const factory AnalyticsEvent.signUp({
    required EventAuthMethod method,
  }) = SignUpEvent;

  const factory AnalyticsEvent.signOut() = SignOutEvent;

  const factory AnalyticsEvent.accountLinked({
    required EventAuthMethod previousMethod,
    required EventAuthMethod newMethod,
  }) = AccountLinkedEvent;

  const factory AnalyticsEvent.habitCompletionLogged({
    required int streakDays,
    required bool isPast,
    required HabitCategoryType habitCategory,
    required bool isBadHabit,
  }) = HabitCompletionLoggedEvent;

  const factory AnalyticsEvent.habitCreated({
    required bool hasPremade,
    required HabitCategoryType category,
    required bool isBadHabit,
    required GoalIntervalType goalIntervalType,
  }) = HabitCreatedEvent;

  const factory AnalyticsEvent.habitDeleted() = HabitDeletedEvent;

  const factory AnalyticsEvent.habitArchived() = HabitArchivedEvent;

  const factory AnalyticsEvent.taskCompleted({
    required bool hadSubtasks,
    required bool linkedToGoal,
  }) = TaskCompletedEvent;

  const factory AnalyticsEvent.taskCreated({
    required bool linkedToProject,
    required bool linkedToGoal,
  }) = TaskCreatedEvent;

  const factory AnalyticsEvent.taskDeleted() = TaskDeletedEvent;

  const factory AnalyticsEvent.goalCompleted({
    required bool hadSubGoals,
    required int daysToComplete,
  }) = GoalCompletedEvent;

  // Custom goal made via the wizard. Does not fire for premade clones,
  // those go through premadeGoalStarted. category can be null.
  const factory AnalyticsEvent.goalCreated({
    required GoalCategoryType? category,
    required TimePeriodType timePeriodType,
  }) = GoalCreatedEvent;

  // Fired once when a user clones a premade goal. The sub-goal cascade
  // stays silent, this is the single top-level event for the adoption.
  const factory AnalyticsEvent.premadeGoalStarted({
    required String premadeGoalId,
    required GoalCategoryType? category,
    required TimePeriodType timePeriodType,
  }) = PremadeGoalStartedEvent;

  // Fires only for real auto-unlocks of a premade sub-goal, not for the
  // initial clone cascade. Gated on anchor == null in CreateNextSubGoalUseCase.
  const factory AnalyticsEvent.premadeSubGoalUnlocked({
    required TimePeriodType timePeriodType,
  }) = PremadeSubGoalUnlockedEvent;

  const factory AnalyticsEvent.goalDeleted() = GoalDeletedEvent;

  const factory AnalyticsEvent.goldSpent({
    required int amount,
    required EventGoldPurpose purpose,
  }) = GoldSpentEvent;

  const factory AnalyticsEvent.habitStreakAchieved({
    required int streakDays,
  }) = HabitStreakAchievedEvent;

  const factory AnalyticsEvent.premadeHabitAdopted({
    required String premadeId,
  }) = PremadeHabitAdoptedEvent;

  const factory AnalyticsEvent.projectCreated() = ProjectCreatedEvent;

  const factory AnalyticsEvent.journalEntryCreated({
    required String? guidedPromptId,
  }) = JournalEntryCreatedEvent;

  const factory AnalyticsEvent.soldierStatsAllocated({
    required int pointsSpent,
  }) = SoldierStatsAllocatedEvent;

  const factory AnalyticsEvent.avatarStatsAllocated({
    required int pointsSpent,
  }) = AvatarStatsAllocatedEvent;

  const factory AnalyticsEvent.avatarClassSelected({
    required String avatarClass,
  }) = AvatarClassSelectedEvent;

  // Entry point of the quest funnel. Compare against battleStarted with
  // source=quest to see picked-but-never-fought drop-off.
  const factory AnalyticsEvent.questAccepted({
    required bool hasSoldierPhase,
  }) = QuestAcceptedEvent;

  // Fired for quest battles and standalone dungeon runs. source tells them apart.
  const factory AnalyticsEvent.battleStarted({
    required EventBattleSource source,
    required int squadSize,
    required int avatarLevel,
  }) = BattleStartedEvent;

  // Fires for quest, dungeon, and arena battles. itemDropped is always
  // false for arena since rewards are gold only.
  const factory AnalyticsEvent.battleCompleted({
    required EventBattleSource source,
    required EventBattleResult result,
    required bool itemDropped,
  }) = BattleCompletedEvent;

  const factory AnalyticsEvent.passwordResetRequested() =
      PasswordResetRequestedEvent;

  const factory AnalyticsEvent.passwordChanged() = PasswordChangedEvent;

  const factory AnalyticsEvent.encryptionKeyTransferred({
    required EventKeyTransferMethod method,
  }) = EncryptionKeyTransferredEvent;

  const factory AnalyticsEvent.accountDeleted() = AccountDeletedEvent;

  // Account reset: data wiped, account kept.
  const factory AnalyticsEvent.accountReset() = AccountResetEvent;

  const factory AnalyticsEvent.remoteResetApplied() = RemoteResetAppliedEvent;

  const factory AnalyticsEvent.remoteAccountDeletionDetected() =
      RemoteAccountDeletionDetectedEvent;

  const factory AnalyticsEvent.shopItemPurchased({
    required ItemRarity rarity,
    required int price,
  }) = ShopItemPurchasedEvent;

  // Player tried to buy something but did not have enough gold. Watch this
  // to spot economy friction - too frequent means prices or drop rates hurt.
  const factory AnalyticsEvent.insufficientGold({
    required int requiredAmount,
    required int currentAmount,
  }) = InsufficientGoldEvent;

  const factory AnalyticsEvent.itemEquipped({
    required EquipmentSlot slot,
    required ItemRarity rarity,
  }) = ItemEquippedEvent;

  const factory AnalyticsEvent.achievementUnlocked({
    required String achievementId,
    required AchievementCategory category,
  }) = AchievementUnlockedEvent;

  // Fires once when the onboarding checklist is seeded for a user. Anchors
  // the activation funnel against checklistItemCompleted.
  const factory AnalyticsEvent.checklistStarted() = ChecklistStartedEvent;

  const factory AnalyticsEvent.checklistItemCompleted({
    required ChecklistItemType item,
    required int stepNumber,
    required int totalCompleted,
    required int hoursSinceAccountCreated,
  }) = ChecklistItemCompletedEvent;

  const factory AnalyticsEvent.checklistCompleted({
    required int durationHours,
  }) = ChecklistCompletedEvent;
}
