// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'analytics_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AnalyticsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnalyticsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent()';
}


}

/// @nodoc
class $AnalyticsEventCopyWith<$Res>  {
$AnalyticsEventCopyWith(AnalyticsEvent _, $Res Function(AnalyticsEvent) __);
}


/// Adds pattern-matching-related methods to [AnalyticsEvent].
extension AnalyticsEventPatterns on AnalyticsEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( LoginEvent value)?  login,TResult Function( SignUpEvent value)?  signUp,TResult Function( SignOutEvent value)?  signOut,TResult Function( AccountLinkedEvent value)?  accountLinked,TResult Function( HabitCompletionLoggedEvent value)?  habitCompletionLogged,TResult Function( HabitCreatedEvent value)?  habitCreated,TResult Function( HabitDeletedEvent value)?  habitDeleted,TResult Function( HabitArchivedEvent value)?  habitArchived,TResult Function( TaskCompletedEvent value)?  taskCompleted,TResult Function( TaskCreatedEvent value)?  taskCreated,TResult Function( TaskDeletedEvent value)?  taskDeleted,TResult Function( GoalCompletedEvent value)?  goalCompleted,TResult Function( GoalCreatedEvent value)?  goalCreated,TResult Function( PremadeGoalStartedEvent value)?  premadeGoalStarted,TResult Function( PremadeSubGoalUnlockedEvent value)?  premadeSubGoalUnlocked,TResult Function( GoalDeletedEvent value)?  goalDeleted,TResult Function( GoldSpentEvent value)?  goldSpent,TResult Function( HabitStreakAchievedEvent value)?  habitStreakAchieved,TResult Function( PremadeHabitAdoptedEvent value)?  premadeHabitAdopted,TResult Function( ProjectCreatedEvent value)?  projectCreated,TResult Function( JournalEntryCreatedEvent value)?  journalEntryCreated,TResult Function( SoldierStatsAllocatedEvent value)?  soldierStatsAllocated,TResult Function( AvatarStatsAllocatedEvent value)?  avatarStatsAllocated,TResult Function( AvatarClassSelectedEvent value)?  avatarClassSelected,TResult Function( QuestAcceptedEvent value)?  questAccepted,TResult Function( BattleStartedEvent value)?  battleStarted,TResult Function( BattleCompletedEvent value)?  battleCompleted,TResult Function( PasswordResetRequestedEvent value)?  passwordResetRequested,TResult Function( PasswordChangedEvent value)?  passwordChanged,TResult Function( EncryptionKeyTransferredEvent value)?  encryptionKeyTransferred,TResult Function( AccountDeletedEvent value)?  accountDeleted,TResult Function( AccountResetEvent value)?  accountReset,TResult Function( RemoteResetAppliedEvent value)?  remoteResetApplied,TResult Function( RemoteAccountDeletionDetectedEvent value)?  remoteAccountDeletionDetected,TResult Function( ShopItemPurchasedEvent value)?  shopItemPurchased,TResult Function( InsufficientGoldEvent value)?  insufficientGold,TResult Function( ItemEquippedEvent value)?  itemEquipped,TResult Function( AchievementUnlockedEvent value)?  achievementUnlocked,TResult Function( ChecklistStartedEvent value)?  checklistStarted,TResult Function( ChecklistItemCompletedEvent value)?  checklistItemCompleted,TResult Function( ChecklistCompletedEvent value)?  checklistCompleted,required TResult orElse(),}){
final _that = this;
switch (_that) {
case LoginEvent() when login != null:
return login(_that);case SignUpEvent() when signUp != null:
return signUp(_that);case SignOutEvent() when signOut != null:
return signOut(_that);case AccountLinkedEvent() when accountLinked != null:
return accountLinked(_that);case HabitCompletionLoggedEvent() when habitCompletionLogged != null:
return habitCompletionLogged(_that);case HabitCreatedEvent() when habitCreated != null:
return habitCreated(_that);case HabitDeletedEvent() when habitDeleted != null:
return habitDeleted(_that);case HabitArchivedEvent() when habitArchived != null:
return habitArchived(_that);case TaskCompletedEvent() when taskCompleted != null:
return taskCompleted(_that);case TaskCreatedEvent() when taskCreated != null:
return taskCreated(_that);case TaskDeletedEvent() when taskDeleted != null:
return taskDeleted(_that);case GoalCompletedEvent() when goalCompleted != null:
return goalCompleted(_that);case GoalCreatedEvent() when goalCreated != null:
return goalCreated(_that);case PremadeGoalStartedEvent() when premadeGoalStarted != null:
return premadeGoalStarted(_that);case PremadeSubGoalUnlockedEvent() when premadeSubGoalUnlocked != null:
return premadeSubGoalUnlocked(_that);case GoalDeletedEvent() when goalDeleted != null:
return goalDeleted(_that);case GoldSpentEvent() when goldSpent != null:
return goldSpent(_that);case HabitStreakAchievedEvent() when habitStreakAchieved != null:
return habitStreakAchieved(_that);case PremadeHabitAdoptedEvent() when premadeHabitAdopted != null:
return premadeHabitAdopted(_that);case ProjectCreatedEvent() when projectCreated != null:
return projectCreated(_that);case JournalEntryCreatedEvent() when journalEntryCreated != null:
return journalEntryCreated(_that);case SoldierStatsAllocatedEvent() when soldierStatsAllocated != null:
return soldierStatsAllocated(_that);case AvatarStatsAllocatedEvent() when avatarStatsAllocated != null:
return avatarStatsAllocated(_that);case AvatarClassSelectedEvent() when avatarClassSelected != null:
return avatarClassSelected(_that);case QuestAcceptedEvent() when questAccepted != null:
return questAccepted(_that);case BattleStartedEvent() when battleStarted != null:
return battleStarted(_that);case BattleCompletedEvent() when battleCompleted != null:
return battleCompleted(_that);case PasswordResetRequestedEvent() when passwordResetRequested != null:
return passwordResetRequested(_that);case PasswordChangedEvent() when passwordChanged != null:
return passwordChanged(_that);case EncryptionKeyTransferredEvent() when encryptionKeyTransferred != null:
return encryptionKeyTransferred(_that);case AccountDeletedEvent() when accountDeleted != null:
return accountDeleted(_that);case AccountResetEvent() when accountReset != null:
return accountReset(_that);case RemoteResetAppliedEvent() when remoteResetApplied != null:
return remoteResetApplied(_that);case RemoteAccountDeletionDetectedEvent() when remoteAccountDeletionDetected != null:
return remoteAccountDeletionDetected(_that);case ShopItemPurchasedEvent() when shopItemPurchased != null:
return shopItemPurchased(_that);case InsufficientGoldEvent() when insufficientGold != null:
return insufficientGold(_that);case ItemEquippedEvent() when itemEquipped != null:
return itemEquipped(_that);case AchievementUnlockedEvent() when achievementUnlocked != null:
return achievementUnlocked(_that);case ChecklistStartedEvent() when checklistStarted != null:
return checklistStarted(_that);case ChecklistItemCompletedEvent() when checklistItemCompleted != null:
return checklistItemCompleted(_that);case ChecklistCompletedEvent() when checklistCompleted != null:
return checklistCompleted(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( LoginEvent value)  login,required TResult Function( SignUpEvent value)  signUp,required TResult Function( SignOutEvent value)  signOut,required TResult Function( AccountLinkedEvent value)  accountLinked,required TResult Function( HabitCompletionLoggedEvent value)  habitCompletionLogged,required TResult Function( HabitCreatedEvent value)  habitCreated,required TResult Function( HabitDeletedEvent value)  habitDeleted,required TResult Function( HabitArchivedEvent value)  habitArchived,required TResult Function( TaskCompletedEvent value)  taskCompleted,required TResult Function( TaskCreatedEvent value)  taskCreated,required TResult Function( TaskDeletedEvent value)  taskDeleted,required TResult Function( GoalCompletedEvent value)  goalCompleted,required TResult Function( GoalCreatedEvent value)  goalCreated,required TResult Function( PremadeGoalStartedEvent value)  premadeGoalStarted,required TResult Function( PremadeSubGoalUnlockedEvent value)  premadeSubGoalUnlocked,required TResult Function( GoalDeletedEvent value)  goalDeleted,required TResult Function( GoldSpentEvent value)  goldSpent,required TResult Function( HabitStreakAchievedEvent value)  habitStreakAchieved,required TResult Function( PremadeHabitAdoptedEvent value)  premadeHabitAdopted,required TResult Function( ProjectCreatedEvent value)  projectCreated,required TResult Function( JournalEntryCreatedEvent value)  journalEntryCreated,required TResult Function( SoldierStatsAllocatedEvent value)  soldierStatsAllocated,required TResult Function( AvatarStatsAllocatedEvent value)  avatarStatsAllocated,required TResult Function( AvatarClassSelectedEvent value)  avatarClassSelected,required TResult Function( QuestAcceptedEvent value)  questAccepted,required TResult Function( BattleStartedEvent value)  battleStarted,required TResult Function( BattleCompletedEvent value)  battleCompleted,required TResult Function( PasswordResetRequestedEvent value)  passwordResetRequested,required TResult Function( PasswordChangedEvent value)  passwordChanged,required TResult Function( EncryptionKeyTransferredEvent value)  encryptionKeyTransferred,required TResult Function( AccountDeletedEvent value)  accountDeleted,required TResult Function( AccountResetEvent value)  accountReset,required TResult Function( RemoteResetAppliedEvent value)  remoteResetApplied,required TResult Function( RemoteAccountDeletionDetectedEvent value)  remoteAccountDeletionDetected,required TResult Function( ShopItemPurchasedEvent value)  shopItemPurchased,required TResult Function( InsufficientGoldEvent value)  insufficientGold,required TResult Function( ItemEquippedEvent value)  itemEquipped,required TResult Function( AchievementUnlockedEvent value)  achievementUnlocked,required TResult Function( ChecklistStartedEvent value)  checklistStarted,required TResult Function( ChecklistItemCompletedEvent value)  checklistItemCompleted,required TResult Function( ChecklistCompletedEvent value)  checklistCompleted,}){
final _that = this;
switch (_that) {
case LoginEvent():
return login(_that);case SignUpEvent():
return signUp(_that);case SignOutEvent():
return signOut(_that);case AccountLinkedEvent():
return accountLinked(_that);case HabitCompletionLoggedEvent():
return habitCompletionLogged(_that);case HabitCreatedEvent():
return habitCreated(_that);case HabitDeletedEvent():
return habitDeleted(_that);case HabitArchivedEvent():
return habitArchived(_that);case TaskCompletedEvent():
return taskCompleted(_that);case TaskCreatedEvent():
return taskCreated(_that);case TaskDeletedEvent():
return taskDeleted(_that);case GoalCompletedEvent():
return goalCompleted(_that);case GoalCreatedEvent():
return goalCreated(_that);case PremadeGoalStartedEvent():
return premadeGoalStarted(_that);case PremadeSubGoalUnlockedEvent():
return premadeSubGoalUnlocked(_that);case GoalDeletedEvent():
return goalDeleted(_that);case GoldSpentEvent():
return goldSpent(_that);case HabitStreakAchievedEvent():
return habitStreakAchieved(_that);case PremadeHabitAdoptedEvent():
return premadeHabitAdopted(_that);case ProjectCreatedEvent():
return projectCreated(_that);case JournalEntryCreatedEvent():
return journalEntryCreated(_that);case SoldierStatsAllocatedEvent():
return soldierStatsAllocated(_that);case AvatarStatsAllocatedEvent():
return avatarStatsAllocated(_that);case AvatarClassSelectedEvent():
return avatarClassSelected(_that);case QuestAcceptedEvent():
return questAccepted(_that);case BattleStartedEvent():
return battleStarted(_that);case BattleCompletedEvent():
return battleCompleted(_that);case PasswordResetRequestedEvent():
return passwordResetRequested(_that);case PasswordChangedEvent():
return passwordChanged(_that);case EncryptionKeyTransferredEvent():
return encryptionKeyTransferred(_that);case AccountDeletedEvent():
return accountDeleted(_that);case AccountResetEvent():
return accountReset(_that);case RemoteResetAppliedEvent():
return remoteResetApplied(_that);case RemoteAccountDeletionDetectedEvent():
return remoteAccountDeletionDetected(_that);case ShopItemPurchasedEvent():
return shopItemPurchased(_that);case InsufficientGoldEvent():
return insufficientGold(_that);case ItemEquippedEvent():
return itemEquipped(_that);case AchievementUnlockedEvent():
return achievementUnlocked(_that);case ChecklistStartedEvent():
return checklistStarted(_that);case ChecklistItemCompletedEvent():
return checklistItemCompleted(_that);case ChecklistCompletedEvent():
return checklistCompleted(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( LoginEvent value)?  login,TResult? Function( SignUpEvent value)?  signUp,TResult? Function( SignOutEvent value)?  signOut,TResult? Function( AccountLinkedEvent value)?  accountLinked,TResult? Function( HabitCompletionLoggedEvent value)?  habitCompletionLogged,TResult? Function( HabitCreatedEvent value)?  habitCreated,TResult? Function( HabitDeletedEvent value)?  habitDeleted,TResult? Function( HabitArchivedEvent value)?  habitArchived,TResult? Function( TaskCompletedEvent value)?  taskCompleted,TResult? Function( TaskCreatedEvent value)?  taskCreated,TResult? Function( TaskDeletedEvent value)?  taskDeleted,TResult? Function( GoalCompletedEvent value)?  goalCompleted,TResult? Function( GoalCreatedEvent value)?  goalCreated,TResult? Function( PremadeGoalStartedEvent value)?  premadeGoalStarted,TResult? Function( PremadeSubGoalUnlockedEvent value)?  premadeSubGoalUnlocked,TResult? Function( GoalDeletedEvent value)?  goalDeleted,TResult? Function( GoldSpentEvent value)?  goldSpent,TResult? Function( HabitStreakAchievedEvent value)?  habitStreakAchieved,TResult? Function( PremadeHabitAdoptedEvent value)?  premadeHabitAdopted,TResult? Function( ProjectCreatedEvent value)?  projectCreated,TResult? Function( JournalEntryCreatedEvent value)?  journalEntryCreated,TResult? Function( SoldierStatsAllocatedEvent value)?  soldierStatsAllocated,TResult? Function( AvatarStatsAllocatedEvent value)?  avatarStatsAllocated,TResult? Function( AvatarClassSelectedEvent value)?  avatarClassSelected,TResult? Function( QuestAcceptedEvent value)?  questAccepted,TResult? Function( BattleStartedEvent value)?  battleStarted,TResult? Function( BattleCompletedEvent value)?  battleCompleted,TResult? Function( PasswordResetRequestedEvent value)?  passwordResetRequested,TResult? Function( PasswordChangedEvent value)?  passwordChanged,TResult? Function( EncryptionKeyTransferredEvent value)?  encryptionKeyTransferred,TResult? Function( AccountDeletedEvent value)?  accountDeleted,TResult? Function( AccountResetEvent value)?  accountReset,TResult? Function( RemoteResetAppliedEvent value)?  remoteResetApplied,TResult? Function( RemoteAccountDeletionDetectedEvent value)?  remoteAccountDeletionDetected,TResult? Function( ShopItemPurchasedEvent value)?  shopItemPurchased,TResult? Function( InsufficientGoldEvent value)?  insufficientGold,TResult? Function( ItemEquippedEvent value)?  itemEquipped,TResult? Function( AchievementUnlockedEvent value)?  achievementUnlocked,TResult? Function( ChecklistStartedEvent value)?  checklistStarted,TResult? Function( ChecklistItemCompletedEvent value)?  checklistItemCompleted,TResult? Function( ChecklistCompletedEvent value)?  checklistCompleted,}){
final _that = this;
switch (_that) {
case LoginEvent() when login != null:
return login(_that);case SignUpEvent() when signUp != null:
return signUp(_that);case SignOutEvent() when signOut != null:
return signOut(_that);case AccountLinkedEvent() when accountLinked != null:
return accountLinked(_that);case HabitCompletionLoggedEvent() when habitCompletionLogged != null:
return habitCompletionLogged(_that);case HabitCreatedEvent() when habitCreated != null:
return habitCreated(_that);case HabitDeletedEvent() when habitDeleted != null:
return habitDeleted(_that);case HabitArchivedEvent() when habitArchived != null:
return habitArchived(_that);case TaskCompletedEvent() when taskCompleted != null:
return taskCompleted(_that);case TaskCreatedEvent() when taskCreated != null:
return taskCreated(_that);case TaskDeletedEvent() when taskDeleted != null:
return taskDeleted(_that);case GoalCompletedEvent() when goalCompleted != null:
return goalCompleted(_that);case GoalCreatedEvent() when goalCreated != null:
return goalCreated(_that);case PremadeGoalStartedEvent() when premadeGoalStarted != null:
return premadeGoalStarted(_that);case PremadeSubGoalUnlockedEvent() when premadeSubGoalUnlocked != null:
return premadeSubGoalUnlocked(_that);case GoalDeletedEvent() when goalDeleted != null:
return goalDeleted(_that);case GoldSpentEvent() when goldSpent != null:
return goldSpent(_that);case HabitStreakAchievedEvent() when habitStreakAchieved != null:
return habitStreakAchieved(_that);case PremadeHabitAdoptedEvent() when premadeHabitAdopted != null:
return premadeHabitAdopted(_that);case ProjectCreatedEvent() when projectCreated != null:
return projectCreated(_that);case JournalEntryCreatedEvent() when journalEntryCreated != null:
return journalEntryCreated(_that);case SoldierStatsAllocatedEvent() when soldierStatsAllocated != null:
return soldierStatsAllocated(_that);case AvatarStatsAllocatedEvent() when avatarStatsAllocated != null:
return avatarStatsAllocated(_that);case AvatarClassSelectedEvent() when avatarClassSelected != null:
return avatarClassSelected(_that);case QuestAcceptedEvent() when questAccepted != null:
return questAccepted(_that);case BattleStartedEvent() when battleStarted != null:
return battleStarted(_that);case BattleCompletedEvent() when battleCompleted != null:
return battleCompleted(_that);case PasswordResetRequestedEvent() when passwordResetRequested != null:
return passwordResetRequested(_that);case PasswordChangedEvent() when passwordChanged != null:
return passwordChanged(_that);case EncryptionKeyTransferredEvent() when encryptionKeyTransferred != null:
return encryptionKeyTransferred(_that);case AccountDeletedEvent() when accountDeleted != null:
return accountDeleted(_that);case AccountResetEvent() when accountReset != null:
return accountReset(_that);case RemoteResetAppliedEvent() when remoteResetApplied != null:
return remoteResetApplied(_that);case RemoteAccountDeletionDetectedEvent() when remoteAccountDeletionDetected != null:
return remoteAccountDeletionDetected(_that);case ShopItemPurchasedEvent() when shopItemPurchased != null:
return shopItemPurchased(_that);case InsufficientGoldEvent() when insufficientGold != null:
return insufficientGold(_that);case ItemEquippedEvent() when itemEquipped != null:
return itemEquipped(_that);case AchievementUnlockedEvent() when achievementUnlocked != null:
return achievementUnlocked(_that);case ChecklistStartedEvent() when checklistStarted != null:
return checklistStarted(_that);case ChecklistItemCompletedEvent() when checklistItemCompleted != null:
return checklistItemCompleted(_that);case ChecklistCompletedEvent() when checklistCompleted != null:
return checklistCompleted(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( EventAuthMethod method)?  login,TResult Function( EventAuthMethod method)?  signUp,TResult Function()?  signOut,TResult Function( EventAuthMethod previousMethod,  EventAuthMethod newMethod)?  accountLinked,TResult Function( int streakDays,  bool isPast,  HabitCategoryType habitCategory,  bool isBadHabit)?  habitCompletionLogged,TResult Function( bool hasPremade,  HabitCategoryType category,  bool isBadHabit,  GoalIntervalType goalIntervalType)?  habitCreated,TResult Function()?  habitDeleted,TResult Function()?  habitArchived,TResult Function( bool hadSubtasks,  bool linkedToGoal)?  taskCompleted,TResult Function( bool linkedToProject,  bool linkedToGoal)?  taskCreated,TResult Function()?  taskDeleted,TResult Function( bool hadSubGoals,  int daysToComplete)?  goalCompleted,TResult Function( GoalCategoryType? category,  TimePeriodType timePeriodType)?  goalCreated,TResult Function( String premadeGoalId,  GoalCategoryType? category,  TimePeriodType timePeriodType)?  premadeGoalStarted,TResult Function( TimePeriodType timePeriodType)?  premadeSubGoalUnlocked,TResult Function()?  goalDeleted,TResult Function( int amount,  EventGoldPurpose purpose)?  goldSpent,TResult Function( int streakDays)?  habitStreakAchieved,TResult Function( String premadeId)?  premadeHabitAdopted,TResult Function()?  projectCreated,TResult Function( String? guidedPromptId)?  journalEntryCreated,TResult Function( int pointsSpent)?  soldierStatsAllocated,TResult Function( int pointsSpent)?  avatarStatsAllocated,TResult Function( String avatarClass)?  avatarClassSelected,TResult Function( bool hasSoldierPhase)?  questAccepted,TResult Function( EventBattleSource source,  int squadSize,  int avatarLevel)?  battleStarted,TResult Function( EventBattleSource source,  EventBattleResult result,  bool itemDropped)?  battleCompleted,TResult Function()?  passwordResetRequested,TResult Function()?  passwordChanged,TResult Function( EventKeyTransferMethod method)?  encryptionKeyTransferred,TResult Function()?  accountDeleted,TResult Function()?  accountReset,TResult Function()?  remoteResetApplied,TResult Function()?  remoteAccountDeletionDetected,TResult Function( ItemRarity rarity,  int price)?  shopItemPurchased,TResult Function( int requiredAmount,  int currentAmount)?  insufficientGold,TResult Function( EquipmentSlot slot,  ItemRarity rarity)?  itemEquipped,TResult Function( String achievementId,  AchievementCategory category)?  achievementUnlocked,TResult Function()?  checklistStarted,TResult Function( ChecklistItemType item,  int stepNumber,  int totalCompleted,  int hoursSinceAccountCreated)?  checklistItemCompleted,TResult Function( int durationHours)?  checklistCompleted,required TResult orElse(),}) {final _that = this;
switch (_that) {
case LoginEvent() when login != null:
return login(_that.method);case SignUpEvent() when signUp != null:
return signUp(_that.method);case SignOutEvent() when signOut != null:
return signOut();case AccountLinkedEvent() when accountLinked != null:
return accountLinked(_that.previousMethod,_that.newMethod);case HabitCompletionLoggedEvent() when habitCompletionLogged != null:
return habitCompletionLogged(_that.streakDays,_that.isPast,_that.habitCategory,_that.isBadHabit);case HabitCreatedEvent() when habitCreated != null:
return habitCreated(_that.hasPremade,_that.category,_that.isBadHabit,_that.goalIntervalType);case HabitDeletedEvent() when habitDeleted != null:
return habitDeleted();case HabitArchivedEvent() when habitArchived != null:
return habitArchived();case TaskCompletedEvent() when taskCompleted != null:
return taskCompleted(_that.hadSubtasks,_that.linkedToGoal);case TaskCreatedEvent() when taskCreated != null:
return taskCreated(_that.linkedToProject,_that.linkedToGoal);case TaskDeletedEvent() when taskDeleted != null:
return taskDeleted();case GoalCompletedEvent() when goalCompleted != null:
return goalCompleted(_that.hadSubGoals,_that.daysToComplete);case GoalCreatedEvent() when goalCreated != null:
return goalCreated(_that.category,_that.timePeriodType);case PremadeGoalStartedEvent() when premadeGoalStarted != null:
return premadeGoalStarted(_that.premadeGoalId,_that.category,_that.timePeriodType);case PremadeSubGoalUnlockedEvent() when premadeSubGoalUnlocked != null:
return premadeSubGoalUnlocked(_that.timePeriodType);case GoalDeletedEvent() when goalDeleted != null:
return goalDeleted();case GoldSpentEvent() when goldSpent != null:
return goldSpent(_that.amount,_that.purpose);case HabitStreakAchievedEvent() when habitStreakAchieved != null:
return habitStreakAchieved(_that.streakDays);case PremadeHabitAdoptedEvent() when premadeHabitAdopted != null:
return premadeHabitAdopted(_that.premadeId);case ProjectCreatedEvent() when projectCreated != null:
return projectCreated();case JournalEntryCreatedEvent() when journalEntryCreated != null:
return journalEntryCreated(_that.guidedPromptId);case SoldierStatsAllocatedEvent() when soldierStatsAllocated != null:
return soldierStatsAllocated(_that.pointsSpent);case AvatarStatsAllocatedEvent() when avatarStatsAllocated != null:
return avatarStatsAllocated(_that.pointsSpent);case AvatarClassSelectedEvent() when avatarClassSelected != null:
return avatarClassSelected(_that.avatarClass);case QuestAcceptedEvent() when questAccepted != null:
return questAccepted(_that.hasSoldierPhase);case BattleStartedEvent() when battleStarted != null:
return battleStarted(_that.source,_that.squadSize,_that.avatarLevel);case BattleCompletedEvent() when battleCompleted != null:
return battleCompleted(_that.source,_that.result,_that.itemDropped);case PasswordResetRequestedEvent() when passwordResetRequested != null:
return passwordResetRequested();case PasswordChangedEvent() when passwordChanged != null:
return passwordChanged();case EncryptionKeyTransferredEvent() when encryptionKeyTransferred != null:
return encryptionKeyTransferred(_that.method);case AccountDeletedEvent() when accountDeleted != null:
return accountDeleted();case AccountResetEvent() when accountReset != null:
return accountReset();case RemoteResetAppliedEvent() when remoteResetApplied != null:
return remoteResetApplied();case RemoteAccountDeletionDetectedEvent() when remoteAccountDeletionDetected != null:
return remoteAccountDeletionDetected();case ShopItemPurchasedEvent() when shopItemPurchased != null:
return shopItemPurchased(_that.rarity,_that.price);case InsufficientGoldEvent() when insufficientGold != null:
return insufficientGold(_that.requiredAmount,_that.currentAmount);case ItemEquippedEvent() when itemEquipped != null:
return itemEquipped(_that.slot,_that.rarity);case AchievementUnlockedEvent() when achievementUnlocked != null:
return achievementUnlocked(_that.achievementId,_that.category);case ChecklistStartedEvent() when checklistStarted != null:
return checklistStarted();case ChecklistItemCompletedEvent() when checklistItemCompleted != null:
return checklistItemCompleted(_that.item,_that.stepNumber,_that.totalCompleted,_that.hoursSinceAccountCreated);case ChecklistCompletedEvent() when checklistCompleted != null:
return checklistCompleted(_that.durationHours);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( EventAuthMethod method)  login,required TResult Function( EventAuthMethod method)  signUp,required TResult Function()  signOut,required TResult Function( EventAuthMethod previousMethod,  EventAuthMethod newMethod)  accountLinked,required TResult Function( int streakDays,  bool isPast,  HabitCategoryType habitCategory,  bool isBadHabit)  habitCompletionLogged,required TResult Function( bool hasPremade,  HabitCategoryType category,  bool isBadHabit,  GoalIntervalType goalIntervalType)  habitCreated,required TResult Function()  habitDeleted,required TResult Function()  habitArchived,required TResult Function( bool hadSubtasks,  bool linkedToGoal)  taskCompleted,required TResult Function( bool linkedToProject,  bool linkedToGoal)  taskCreated,required TResult Function()  taskDeleted,required TResult Function( bool hadSubGoals,  int daysToComplete)  goalCompleted,required TResult Function( GoalCategoryType? category,  TimePeriodType timePeriodType)  goalCreated,required TResult Function( String premadeGoalId,  GoalCategoryType? category,  TimePeriodType timePeriodType)  premadeGoalStarted,required TResult Function( TimePeriodType timePeriodType)  premadeSubGoalUnlocked,required TResult Function()  goalDeleted,required TResult Function( int amount,  EventGoldPurpose purpose)  goldSpent,required TResult Function( int streakDays)  habitStreakAchieved,required TResult Function( String premadeId)  premadeHabitAdopted,required TResult Function()  projectCreated,required TResult Function( String? guidedPromptId)  journalEntryCreated,required TResult Function( int pointsSpent)  soldierStatsAllocated,required TResult Function( int pointsSpent)  avatarStatsAllocated,required TResult Function( String avatarClass)  avatarClassSelected,required TResult Function( bool hasSoldierPhase)  questAccepted,required TResult Function( EventBattleSource source,  int squadSize,  int avatarLevel)  battleStarted,required TResult Function( EventBattleSource source,  EventBattleResult result,  bool itemDropped)  battleCompleted,required TResult Function()  passwordResetRequested,required TResult Function()  passwordChanged,required TResult Function( EventKeyTransferMethod method)  encryptionKeyTransferred,required TResult Function()  accountDeleted,required TResult Function()  accountReset,required TResult Function()  remoteResetApplied,required TResult Function()  remoteAccountDeletionDetected,required TResult Function( ItemRarity rarity,  int price)  shopItemPurchased,required TResult Function( int requiredAmount,  int currentAmount)  insufficientGold,required TResult Function( EquipmentSlot slot,  ItemRarity rarity)  itemEquipped,required TResult Function( String achievementId,  AchievementCategory category)  achievementUnlocked,required TResult Function()  checklistStarted,required TResult Function( ChecklistItemType item,  int stepNumber,  int totalCompleted,  int hoursSinceAccountCreated)  checklistItemCompleted,required TResult Function( int durationHours)  checklistCompleted,}) {final _that = this;
switch (_that) {
case LoginEvent():
return login(_that.method);case SignUpEvent():
return signUp(_that.method);case SignOutEvent():
return signOut();case AccountLinkedEvent():
return accountLinked(_that.previousMethod,_that.newMethod);case HabitCompletionLoggedEvent():
return habitCompletionLogged(_that.streakDays,_that.isPast,_that.habitCategory,_that.isBadHabit);case HabitCreatedEvent():
return habitCreated(_that.hasPremade,_that.category,_that.isBadHabit,_that.goalIntervalType);case HabitDeletedEvent():
return habitDeleted();case HabitArchivedEvent():
return habitArchived();case TaskCompletedEvent():
return taskCompleted(_that.hadSubtasks,_that.linkedToGoal);case TaskCreatedEvent():
return taskCreated(_that.linkedToProject,_that.linkedToGoal);case TaskDeletedEvent():
return taskDeleted();case GoalCompletedEvent():
return goalCompleted(_that.hadSubGoals,_that.daysToComplete);case GoalCreatedEvent():
return goalCreated(_that.category,_that.timePeriodType);case PremadeGoalStartedEvent():
return premadeGoalStarted(_that.premadeGoalId,_that.category,_that.timePeriodType);case PremadeSubGoalUnlockedEvent():
return premadeSubGoalUnlocked(_that.timePeriodType);case GoalDeletedEvent():
return goalDeleted();case GoldSpentEvent():
return goldSpent(_that.amount,_that.purpose);case HabitStreakAchievedEvent():
return habitStreakAchieved(_that.streakDays);case PremadeHabitAdoptedEvent():
return premadeHabitAdopted(_that.premadeId);case ProjectCreatedEvent():
return projectCreated();case JournalEntryCreatedEvent():
return journalEntryCreated(_that.guidedPromptId);case SoldierStatsAllocatedEvent():
return soldierStatsAllocated(_that.pointsSpent);case AvatarStatsAllocatedEvent():
return avatarStatsAllocated(_that.pointsSpent);case AvatarClassSelectedEvent():
return avatarClassSelected(_that.avatarClass);case QuestAcceptedEvent():
return questAccepted(_that.hasSoldierPhase);case BattleStartedEvent():
return battleStarted(_that.source,_that.squadSize,_that.avatarLevel);case BattleCompletedEvent():
return battleCompleted(_that.source,_that.result,_that.itemDropped);case PasswordResetRequestedEvent():
return passwordResetRequested();case PasswordChangedEvent():
return passwordChanged();case EncryptionKeyTransferredEvent():
return encryptionKeyTransferred(_that.method);case AccountDeletedEvent():
return accountDeleted();case AccountResetEvent():
return accountReset();case RemoteResetAppliedEvent():
return remoteResetApplied();case RemoteAccountDeletionDetectedEvent():
return remoteAccountDeletionDetected();case ShopItemPurchasedEvent():
return shopItemPurchased(_that.rarity,_that.price);case InsufficientGoldEvent():
return insufficientGold(_that.requiredAmount,_that.currentAmount);case ItemEquippedEvent():
return itemEquipped(_that.slot,_that.rarity);case AchievementUnlockedEvent():
return achievementUnlocked(_that.achievementId,_that.category);case ChecklistStartedEvent():
return checklistStarted();case ChecklistItemCompletedEvent():
return checklistItemCompleted(_that.item,_that.stepNumber,_that.totalCompleted,_that.hoursSinceAccountCreated);case ChecklistCompletedEvent():
return checklistCompleted(_that.durationHours);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( EventAuthMethod method)?  login,TResult? Function( EventAuthMethod method)?  signUp,TResult? Function()?  signOut,TResult? Function( EventAuthMethod previousMethod,  EventAuthMethod newMethod)?  accountLinked,TResult? Function( int streakDays,  bool isPast,  HabitCategoryType habitCategory,  bool isBadHabit)?  habitCompletionLogged,TResult? Function( bool hasPremade,  HabitCategoryType category,  bool isBadHabit,  GoalIntervalType goalIntervalType)?  habitCreated,TResult? Function()?  habitDeleted,TResult? Function()?  habitArchived,TResult? Function( bool hadSubtasks,  bool linkedToGoal)?  taskCompleted,TResult? Function( bool linkedToProject,  bool linkedToGoal)?  taskCreated,TResult? Function()?  taskDeleted,TResult? Function( bool hadSubGoals,  int daysToComplete)?  goalCompleted,TResult? Function( GoalCategoryType? category,  TimePeriodType timePeriodType)?  goalCreated,TResult? Function( String premadeGoalId,  GoalCategoryType? category,  TimePeriodType timePeriodType)?  premadeGoalStarted,TResult? Function( TimePeriodType timePeriodType)?  premadeSubGoalUnlocked,TResult? Function()?  goalDeleted,TResult? Function( int amount,  EventGoldPurpose purpose)?  goldSpent,TResult? Function( int streakDays)?  habitStreakAchieved,TResult? Function( String premadeId)?  premadeHabitAdopted,TResult? Function()?  projectCreated,TResult? Function( String? guidedPromptId)?  journalEntryCreated,TResult? Function( int pointsSpent)?  soldierStatsAllocated,TResult? Function( int pointsSpent)?  avatarStatsAllocated,TResult? Function( String avatarClass)?  avatarClassSelected,TResult? Function( bool hasSoldierPhase)?  questAccepted,TResult? Function( EventBattleSource source,  int squadSize,  int avatarLevel)?  battleStarted,TResult? Function( EventBattleSource source,  EventBattleResult result,  bool itemDropped)?  battleCompleted,TResult? Function()?  passwordResetRequested,TResult? Function()?  passwordChanged,TResult? Function( EventKeyTransferMethod method)?  encryptionKeyTransferred,TResult? Function()?  accountDeleted,TResult? Function()?  accountReset,TResult? Function()?  remoteResetApplied,TResult? Function()?  remoteAccountDeletionDetected,TResult? Function( ItemRarity rarity,  int price)?  shopItemPurchased,TResult? Function( int requiredAmount,  int currentAmount)?  insufficientGold,TResult? Function( EquipmentSlot slot,  ItemRarity rarity)?  itemEquipped,TResult? Function( String achievementId,  AchievementCategory category)?  achievementUnlocked,TResult? Function()?  checklistStarted,TResult? Function( ChecklistItemType item,  int stepNumber,  int totalCompleted,  int hoursSinceAccountCreated)?  checklistItemCompleted,TResult? Function( int durationHours)?  checklistCompleted,}) {final _that = this;
switch (_that) {
case LoginEvent() when login != null:
return login(_that.method);case SignUpEvent() when signUp != null:
return signUp(_that.method);case SignOutEvent() when signOut != null:
return signOut();case AccountLinkedEvent() when accountLinked != null:
return accountLinked(_that.previousMethod,_that.newMethod);case HabitCompletionLoggedEvent() when habitCompletionLogged != null:
return habitCompletionLogged(_that.streakDays,_that.isPast,_that.habitCategory,_that.isBadHabit);case HabitCreatedEvent() when habitCreated != null:
return habitCreated(_that.hasPremade,_that.category,_that.isBadHabit,_that.goalIntervalType);case HabitDeletedEvent() when habitDeleted != null:
return habitDeleted();case HabitArchivedEvent() when habitArchived != null:
return habitArchived();case TaskCompletedEvent() when taskCompleted != null:
return taskCompleted(_that.hadSubtasks,_that.linkedToGoal);case TaskCreatedEvent() when taskCreated != null:
return taskCreated(_that.linkedToProject,_that.linkedToGoal);case TaskDeletedEvent() when taskDeleted != null:
return taskDeleted();case GoalCompletedEvent() when goalCompleted != null:
return goalCompleted(_that.hadSubGoals,_that.daysToComplete);case GoalCreatedEvent() when goalCreated != null:
return goalCreated(_that.category,_that.timePeriodType);case PremadeGoalStartedEvent() when premadeGoalStarted != null:
return premadeGoalStarted(_that.premadeGoalId,_that.category,_that.timePeriodType);case PremadeSubGoalUnlockedEvent() when premadeSubGoalUnlocked != null:
return premadeSubGoalUnlocked(_that.timePeriodType);case GoalDeletedEvent() when goalDeleted != null:
return goalDeleted();case GoldSpentEvent() when goldSpent != null:
return goldSpent(_that.amount,_that.purpose);case HabitStreakAchievedEvent() when habitStreakAchieved != null:
return habitStreakAchieved(_that.streakDays);case PremadeHabitAdoptedEvent() when premadeHabitAdopted != null:
return premadeHabitAdopted(_that.premadeId);case ProjectCreatedEvent() when projectCreated != null:
return projectCreated();case JournalEntryCreatedEvent() when journalEntryCreated != null:
return journalEntryCreated(_that.guidedPromptId);case SoldierStatsAllocatedEvent() when soldierStatsAllocated != null:
return soldierStatsAllocated(_that.pointsSpent);case AvatarStatsAllocatedEvent() when avatarStatsAllocated != null:
return avatarStatsAllocated(_that.pointsSpent);case AvatarClassSelectedEvent() when avatarClassSelected != null:
return avatarClassSelected(_that.avatarClass);case QuestAcceptedEvent() when questAccepted != null:
return questAccepted(_that.hasSoldierPhase);case BattleStartedEvent() when battleStarted != null:
return battleStarted(_that.source,_that.squadSize,_that.avatarLevel);case BattleCompletedEvent() when battleCompleted != null:
return battleCompleted(_that.source,_that.result,_that.itemDropped);case PasswordResetRequestedEvent() when passwordResetRequested != null:
return passwordResetRequested();case PasswordChangedEvent() when passwordChanged != null:
return passwordChanged();case EncryptionKeyTransferredEvent() when encryptionKeyTransferred != null:
return encryptionKeyTransferred(_that.method);case AccountDeletedEvent() when accountDeleted != null:
return accountDeleted();case AccountResetEvent() when accountReset != null:
return accountReset();case RemoteResetAppliedEvent() when remoteResetApplied != null:
return remoteResetApplied();case RemoteAccountDeletionDetectedEvent() when remoteAccountDeletionDetected != null:
return remoteAccountDeletionDetected();case ShopItemPurchasedEvent() when shopItemPurchased != null:
return shopItemPurchased(_that.rarity,_that.price);case InsufficientGoldEvent() when insufficientGold != null:
return insufficientGold(_that.requiredAmount,_that.currentAmount);case ItemEquippedEvent() when itemEquipped != null:
return itemEquipped(_that.slot,_that.rarity);case AchievementUnlockedEvent() when achievementUnlocked != null:
return achievementUnlocked(_that.achievementId,_that.category);case ChecklistStartedEvent() when checklistStarted != null:
return checklistStarted();case ChecklistItemCompletedEvent() when checklistItemCompleted != null:
return checklistItemCompleted(_that.item,_that.stepNumber,_that.totalCompleted,_that.hoursSinceAccountCreated);case ChecklistCompletedEvent() when checklistCompleted != null:
return checklistCompleted(_that.durationHours);case _:
  return null;

}
}

}

/// @nodoc


class LoginEvent extends AnalyticsEvent {
  const LoginEvent({required this.method}): super._();
  

 final  EventAuthMethod method;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginEventCopyWith<LoginEvent> get copyWith => _$LoginEventCopyWithImpl<LoginEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent&&(identical(other.method, method) || other.method == method));
}


@override
int get hashCode => Object.hash(runtimeType,method);

@override
String toString() {
  return 'AnalyticsEvent.login(method: $method)';
}


}

/// @nodoc
abstract mixin class $LoginEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $LoginEventCopyWith(LoginEvent value, $Res Function(LoginEvent) _then) = _$LoginEventCopyWithImpl;
@useResult
$Res call({
 EventAuthMethod method
});




}
/// @nodoc
class _$LoginEventCopyWithImpl<$Res>
    implements $LoginEventCopyWith<$Res> {
  _$LoginEventCopyWithImpl(this._self, this._then);

  final LoginEvent _self;
  final $Res Function(LoginEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? method = null,}) {
  return _then(LoginEvent(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as EventAuthMethod,
  ));
}


}

/// @nodoc


class SignUpEvent extends AnalyticsEvent {
  const SignUpEvent({required this.method}): super._();
  

 final  EventAuthMethod method;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpEventCopyWith<SignUpEvent> get copyWith => _$SignUpEventCopyWithImpl<SignUpEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpEvent&&(identical(other.method, method) || other.method == method));
}


@override
int get hashCode => Object.hash(runtimeType,method);

@override
String toString() {
  return 'AnalyticsEvent.signUp(method: $method)';
}


}

/// @nodoc
abstract mixin class $SignUpEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $SignUpEventCopyWith(SignUpEvent value, $Res Function(SignUpEvent) _then) = _$SignUpEventCopyWithImpl;
@useResult
$Res call({
 EventAuthMethod method
});




}
/// @nodoc
class _$SignUpEventCopyWithImpl<$Res>
    implements $SignUpEventCopyWith<$Res> {
  _$SignUpEventCopyWithImpl(this._self, this._then);

  final SignUpEvent _self;
  final $Res Function(SignUpEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? method = null,}) {
  return _then(SignUpEvent(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as EventAuthMethod,
  ));
}


}

/// @nodoc


class SignOutEvent extends AnalyticsEvent {
  const SignOutEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignOutEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.signOut()';
}


}




/// @nodoc


class AccountLinkedEvent extends AnalyticsEvent {
  const AccountLinkedEvent({required this.previousMethod, required this.newMethod}): super._();
  

 final  EventAuthMethod previousMethod;
 final  EventAuthMethod newMethod;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AccountLinkedEventCopyWith<AccountLinkedEvent> get copyWith => _$AccountLinkedEventCopyWithImpl<AccountLinkedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountLinkedEvent&&(identical(other.previousMethod, previousMethod) || other.previousMethod == previousMethod)&&(identical(other.newMethod, newMethod) || other.newMethod == newMethod));
}


@override
int get hashCode => Object.hash(runtimeType,previousMethod,newMethod);

@override
String toString() {
  return 'AnalyticsEvent.accountLinked(previousMethod: $previousMethod, newMethod: $newMethod)';
}


}

/// @nodoc
abstract mixin class $AccountLinkedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $AccountLinkedEventCopyWith(AccountLinkedEvent value, $Res Function(AccountLinkedEvent) _then) = _$AccountLinkedEventCopyWithImpl;
@useResult
$Res call({
 EventAuthMethod previousMethod, EventAuthMethod newMethod
});




}
/// @nodoc
class _$AccountLinkedEventCopyWithImpl<$Res>
    implements $AccountLinkedEventCopyWith<$Res> {
  _$AccountLinkedEventCopyWithImpl(this._self, this._then);

  final AccountLinkedEvent _self;
  final $Res Function(AccountLinkedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? previousMethod = null,Object? newMethod = null,}) {
  return _then(AccountLinkedEvent(
previousMethod: null == previousMethod ? _self.previousMethod : previousMethod // ignore: cast_nullable_to_non_nullable
as EventAuthMethod,newMethod: null == newMethod ? _self.newMethod : newMethod // ignore: cast_nullable_to_non_nullable
as EventAuthMethod,
  ));
}


}

/// @nodoc


class HabitCompletionLoggedEvent extends AnalyticsEvent {
  const HabitCompletionLoggedEvent({required this.streakDays, required this.isPast, required this.habitCategory, required this.isBadHabit}): super._();
  

 final  int streakDays;
 final  bool isPast;
 final  HabitCategoryType habitCategory;
 final  bool isBadHabit;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCompletionLoggedEventCopyWith<HabitCompletionLoggedEvent> get copyWith => _$HabitCompletionLoggedEventCopyWithImpl<HabitCompletionLoggedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCompletionLoggedEvent&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays)&&(identical(other.isPast, isPast) || other.isPast == isPast)&&(identical(other.habitCategory, habitCategory) || other.habitCategory == habitCategory)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit));
}


@override
int get hashCode => Object.hash(runtimeType,streakDays,isPast,habitCategory,isBadHabit);

@override
String toString() {
  return 'AnalyticsEvent.habitCompletionLogged(streakDays: $streakDays, isPast: $isPast, habitCategory: $habitCategory, isBadHabit: $isBadHabit)';
}


}

/// @nodoc
abstract mixin class $HabitCompletionLoggedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $HabitCompletionLoggedEventCopyWith(HabitCompletionLoggedEvent value, $Res Function(HabitCompletionLoggedEvent) _then) = _$HabitCompletionLoggedEventCopyWithImpl;
@useResult
$Res call({
 int streakDays, bool isPast, HabitCategoryType habitCategory, bool isBadHabit
});




}
/// @nodoc
class _$HabitCompletionLoggedEventCopyWithImpl<$Res>
    implements $HabitCompletionLoggedEventCopyWith<$Res> {
  _$HabitCompletionLoggedEventCopyWithImpl(this._self, this._then);

  final HabitCompletionLoggedEvent _self;
  final $Res Function(HabitCompletionLoggedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? streakDays = null,Object? isPast = null,Object? habitCategory = null,Object? isBadHabit = null,}) {
  return _then(HabitCompletionLoggedEvent(
streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,isPast: null == isPast ? _self.isPast : isPast // ignore: cast_nullable_to_non_nullable
as bool,habitCategory: null == habitCategory ? _self.habitCategory : habitCategory // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class HabitCreatedEvent extends AnalyticsEvent {
  const HabitCreatedEvent({required this.hasPremade, required this.category, required this.isBadHabit, required this.goalIntervalType}): super._();
  

 final  bool hasPremade;
 final  HabitCategoryType category;
 final  bool isBadHabit;
 final  GoalIntervalType goalIntervalType;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCreatedEventCopyWith<HabitCreatedEvent> get copyWith => _$HabitCreatedEventCopyWithImpl<HabitCreatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitCreatedEvent&&(identical(other.hasPremade, hasPremade) || other.hasPremade == hasPremade)&&(identical(other.category, category) || other.category == category)&&(identical(other.isBadHabit, isBadHabit) || other.isBadHabit == isBadHabit)&&(identical(other.goalIntervalType, goalIntervalType) || other.goalIntervalType == goalIntervalType));
}


@override
int get hashCode => Object.hash(runtimeType,hasPremade,category,isBadHabit,goalIntervalType);

@override
String toString() {
  return 'AnalyticsEvent.habitCreated(hasPremade: $hasPremade, category: $category, isBadHabit: $isBadHabit, goalIntervalType: $goalIntervalType)';
}


}

/// @nodoc
abstract mixin class $HabitCreatedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $HabitCreatedEventCopyWith(HabitCreatedEvent value, $Res Function(HabitCreatedEvent) _then) = _$HabitCreatedEventCopyWithImpl;
@useResult
$Res call({
 bool hasPremade, HabitCategoryType category, bool isBadHabit, GoalIntervalType goalIntervalType
});




}
/// @nodoc
class _$HabitCreatedEventCopyWithImpl<$Res>
    implements $HabitCreatedEventCopyWith<$Res> {
  _$HabitCreatedEventCopyWithImpl(this._self, this._then);

  final HabitCreatedEvent _self;
  final $Res Function(HabitCreatedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hasPremade = null,Object? category = null,Object? isBadHabit = null,Object? goalIntervalType = null,}) {
  return _then(HabitCreatedEvent(
hasPremade: null == hasPremade ? _self.hasPremade : hasPremade // ignore: cast_nullable_to_non_nullable
as bool,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as HabitCategoryType,isBadHabit: null == isBadHabit ? _self.isBadHabit : isBadHabit // ignore: cast_nullable_to_non_nullable
as bool,goalIntervalType: null == goalIntervalType ? _self.goalIntervalType : goalIntervalType // ignore: cast_nullable_to_non_nullable
as GoalIntervalType,
  ));
}


}

/// @nodoc


class HabitDeletedEvent extends AnalyticsEvent {
  const HabitDeletedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitDeletedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.habitDeleted()';
}


}




/// @nodoc


class HabitArchivedEvent extends AnalyticsEvent {
  const HabitArchivedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitArchivedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.habitArchived()';
}


}




/// @nodoc


class TaskCompletedEvent extends AnalyticsEvent {
  const TaskCompletedEvent({required this.hadSubtasks, required this.linkedToGoal}): super._();
  

 final  bool hadSubtasks;
 final  bool linkedToGoal;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskCompletedEventCopyWith<TaskCompletedEvent> get copyWith => _$TaskCompletedEventCopyWithImpl<TaskCompletedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskCompletedEvent&&(identical(other.hadSubtasks, hadSubtasks) || other.hadSubtasks == hadSubtasks)&&(identical(other.linkedToGoal, linkedToGoal) || other.linkedToGoal == linkedToGoal));
}


@override
int get hashCode => Object.hash(runtimeType,hadSubtasks,linkedToGoal);

@override
String toString() {
  return 'AnalyticsEvent.taskCompleted(hadSubtasks: $hadSubtasks, linkedToGoal: $linkedToGoal)';
}


}

/// @nodoc
abstract mixin class $TaskCompletedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $TaskCompletedEventCopyWith(TaskCompletedEvent value, $Res Function(TaskCompletedEvent) _then) = _$TaskCompletedEventCopyWithImpl;
@useResult
$Res call({
 bool hadSubtasks, bool linkedToGoal
});




}
/// @nodoc
class _$TaskCompletedEventCopyWithImpl<$Res>
    implements $TaskCompletedEventCopyWith<$Res> {
  _$TaskCompletedEventCopyWithImpl(this._self, this._then);

  final TaskCompletedEvent _self;
  final $Res Function(TaskCompletedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hadSubtasks = null,Object? linkedToGoal = null,}) {
  return _then(TaskCompletedEvent(
hadSubtasks: null == hadSubtasks ? _self.hadSubtasks : hadSubtasks // ignore: cast_nullable_to_non_nullable
as bool,linkedToGoal: null == linkedToGoal ? _self.linkedToGoal : linkedToGoal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class TaskCreatedEvent extends AnalyticsEvent {
  const TaskCreatedEvent({required this.linkedToProject, required this.linkedToGoal}): super._();
  

 final  bool linkedToProject;
 final  bool linkedToGoal;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskCreatedEventCopyWith<TaskCreatedEvent> get copyWith => _$TaskCreatedEventCopyWithImpl<TaskCreatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskCreatedEvent&&(identical(other.linkedToProject, linkedToProject) || other.linkedToProject == linkedToProject)&&(identical(other.linkedToGoal, linkedToGoal) || other.linkedToGoal == linkedToGoal));
}


@override
int get hashCode => Object.hash(runtimeType,linkedToProject,linkedToGoal);

@override
String toString() {
  return 'AnalyticsEvent.taskCreated(linkedToProject: $linkedToProject, linkedToGoal: $linkedToGoal)';
}


}

/// @nodoc
abstract mixin class $TaskCreatedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $TaskCreatedEventCopyWith(TaskCreatedEvent value, $Res Function(TaskCreatedEvent) _then) = _$TaskCreatedEventCopyWithImpl;
@useResult
$Res call({
 bool linkedToProject, bool linkedToGoal
});




}
/// @nodoc
class _$TaskCreatedEventCopyWithImpl<$Res>
    implements $TaskCreatedEventCopyWith<$Res> {
  _$TaskCreatedEventCopyWithImpl(this._self, this._then);

  final TaskCreatedEvent _self;
  final $Res Function(TaskCreatedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? linkedToProject = null,Object? linkedToGoal = null,}) {
  return _then(TaskCreatedEvent(
linkedToProject: null == linkedToProject ? _self.linkedToProject : linkedToProject // ignore: cast_nullable_to_non_nullable
as bool,linkedToGoal: null == linkedToGoal ? _self.linkedToGoal : linkedToGoal // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class TaskDeletedEvent extends AnalyticsEvent {
  const TaskDeletedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskDeletedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.taskDeleted()';
}


}




/// @nodoc


class GoalCompletedEvent extends AnalyticsEvent {
  const GoalCompletedEvent({required this.hadSubGoals, required this.daysToComplete}): super._();
  

 final  bool hadSubGoals;
 final  int daysToComplete;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalCompletedEventCopyWith<GoalCompletedEvent> get copyWith => _$GoalCompletedEventCopyWithImpl<GoalCompletedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalCompletedEvent&&(identical(other.hadSubGoals, hadSubGoals) || other.hadSubGoals == hadSubGoals)&&(identical(other.daysToComplete, daysToComplete) || other.daysToComplete == daysToComplete));
}


@override
int get hashCode => Object.hash(runtimeType,hadSubGoals,daysToComplete);

@override
String toString() {
  return 'AnalyticsEvent.goalCompleted(hadSubGoals: $hadSubGoals, daysToComplete: $daysToComplete)';
}


}

/// @nodoc
abstract mixin class $GoalCompletedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $GoalCompletedEventCopyWith(GoalCompletedEvent value, $Res Function(GoalCompletedEvent) _then) = _$GoalCompletedEventCopyWithImpl;
@useResult
$Res call({
 bool hadSubGoals, int daysToComplete
});




}
/// @nodoc
class _$GoalCompletedEventCopyWithImpl<$Res>
    implements $GoalCompletedEventCopyWith<$Res> {
  _$GoalCompletedEventCopyWithImpl(this._self, this._then);

  final GoalCompletedEvent _self;
  final $Res Function(GoalCompletedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hadSubGoals = null,Object? daysToComplete = null,}) {
  return _then(GoalCompletedEvent(
hadSubGoals: null == hadSubGoals ? _self.hadSubGoals : hadSubGoals // ignore: cast_nullable_to_non_nullable
as bool,daysToComplete: null == daysToComplete ? _self.daysToComplete : daysToComplete // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class GoalCreatedEvent extends AnalyticsEvent {
  const GoalCreatedEvent({required this.category, required this.timePeriodType}): super._();
  

 final  GoalCategoryType? category;
 final  TimePeriodType timePeriodType;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoalCreatedEventCopyWith<GoalCreatedEvent> get copyWith => _$GoalCreatedEventCopyWithImpl<GoalCreatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalCreatedEvent&&(identical(other.category, category) || other.category == category)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType));
}


@override
int get hashCode => Object.hash(runtimeType,category,timePeriodType);

@override
String toString() {
  return 'AnalyticsEvent.goalCreated(category: $category, timePeriodType: $timePeriodType)';
}


}

/// @nodoc
abstract mixin class $GoalCreatedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $GoalCreatedEventCopyWith(GoalCreatedEvent value, $Res Function(GoalCreatedEvent) _then) = _$GoalCreatedEventCopyWithImpl;
@useResult
$Res call({
 GoalCategoryType? category, TimePeriodType timePeriodType
});




}
/// @nodoc
class _$GoalCreatedEventCopyWithImpl<$Res>
    implements $GoalCreatedEventCopyWith<$Res> {
  _$GoalCreatedEventCopyWithImpl(this._self, this._then);

  final GoalCreatedEvent _self;
  final $Res Function(GoalCreatedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = freezed,Object? timePeriodType = null,}) {
  return _then(GoalCreatedEvent(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,
  ));
}


}

/// @nodoc


class PremadeGoalStartedEvent extends AnalyticsEvent {
  const PremadeGoalStartedEvent({required this.premadeGoalId, required this.category, required this.timePeriodType}): super._();
  

 final  String premadeGoalId;
 final  GoalCategoryType? category;
 final  TimePeriodType timePeriodType;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeGoalStartedEventCopyWith<PremadeGoalStartedEvent> get copyWith => _$PremadeGoalStartedEventCopyWithImpl<PremadeGoalStartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeGoalStartedEvent&&(identical(other.premadeGoalId, premadeGoalId) || other.premadeGoalId == premadeGoalId)&&(identical(other.category, category) || other.category == category)&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType));
}


@override
int get hashCode => Object.hash(runtimeType,premadeGoalId,category,timePeriodType);

@override
String toString() {
  return 'AnalyticsEvent.premadeGoalStarted(premadeGoalId: $premadeGoalId, category: $category, timePeriodType: $timePeriodType)';
}


}

/// @nodoc
abstract mixin class $PremadeGoalStartedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $PremadeGoalStartedEventCopyWith(PremadeGoalStartedEvent value, $Res Function(PremadeGoalStartedEvent) _then) = _$PremadeGoalStartedEventCopyWithImpl;
@useResult
$Res call({
 String premadeGoalId, GoalCategoryType? category, TimePeriodType timePeriodType
});




}
/// @nodoc
class _$PremadeGoalStartedEventCopyWithImpl<$Res>
    implements $PremadeGoalStartedEventCopyWith<$Res> {
  _$PremadeGoalStartedEventCopyWithImpl(this._self, this._then);

  final PremadeGoalStartedEvent _self;
  final $Res Function(PremadeGoalStartedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? premadeGoalId = null,Object? category = freezed,Object? timePeriodType = null,}) {
  return _then(PremadeGoalStartedEvent(
premadeGoalId: null == premadeGoalId ? _self.premadeGoalId : premadeGoalId // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as GoalCategoryType?,timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,
  ));
}


}

/// @nodoc


class PremadeSubGoalUnlockedEvent extends AnalyticsEvent {
  const PremadeSubGoalUnlockedEvent({required this.timePeriodType}): super._();
  

 final  TimePeriodType timePeriodType;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeSubGoalUnlockedEventCopyWith<PremadeSubGoalUnlockedEvent> get copyWith => _$PremadeSubGoalUnlockedEventCopyWithImpl<PremadeSubGoalUnlockedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeSubGoalUnlockedEvent&&(identical(other.timePeriodType, timePeriodType) || other.timePeriodType == timePeriodType));
}


@override
int get hashCode => Object.hash(runtimeType,timePeriodType);

@override
String toString() {
  return 'AnalyticsEvent.premadeSubGoalUnlocked(timePeriodType: $timePeriodType)';
}


}

/// @nodoc
abstract mixin class $PremadeSubGoalUnlockedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $PremadeSubGoalUnlockedEventCopyWith(PremadeSubGoalUnlockedEvent value, $Res Function(PremadeSubGoalUnlockedEvent) _then) = _$PremadeSubGoalUnlockedEventCopyWithImpl;
@useResult
$Res call({
 TimePeriodType timePeriodType
});




}
/// @nodoc
class _$PremadeSubGoalUnlockedEventCopyWithImpl<$Res>
    implements $PremadeSubGoalUnlockedEventCopyWith<$Res> {
  _$PremadeSubGoalUnlockedEventCopyWithImpl(this._self, this._then);

  final PremadeSubGoalUnlockedEvent _self;
  final $Res Function(PremadeSubGoalUnlockedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? timePeriodType = null,}) {
  return _then(PremadeSubGoalUnlockedEvent(
timePeriodType: null == timePeriodType ? _self.timePeriodType : timePeriodType // ignore: cast_nullable_to_non_nullable
as TimePeriodType,
  ));
}


}

/// @nodoc


class GoalDeletedEvent extends AnalyticsEvent {
  const GoalDeletedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoalDeletedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.goalDeleted()';
}


}




/// @nodoc


class GoldSpentEvent extends AnalyticsEvent {
  const GoldSpentEvent({required this.amount, required this.purpose}): super._();
  

 final  int amount;
 final  EventGoldPurpose purpose;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoldSpentEventCopyWith<GoldSpentEvent> get copyWith => _$GoldSpentEventCopyWithImpl<GoldSpentEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoldSpentEvent&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.purpose, purpose) || other.purpose == purpose));
}


@override
int get hashCode => Object.hash(runtimeType,amount,purpose);

@override
String toString() {
  return 'AnalyticsEvent.goldSpent(amount: $amount, purpose: $purpose)';
}


}

/// @nodoc
abstract mixin class $GoldSpentEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $GoldSpentEventCopyWith(GoldSpentEvent value, $Res Function(GoldSpentEvent) _then) = _$GoldSpentEventCopyWithImpl;
@useResult
$Res call({
 int amount, EventGoldPurpose purpose
});




}
/// @nodoc
class _$GoldSpentEventCopyWithImpl<$Res>
    implements $GoldSpentEventCopyWith<$Res> {
  _$GoldSpentEventCopyWithImpl(this._self, this._then);

  final GoldSpentEvent _self;
  final $Res Function(GoldSpentEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? amount = null,Object? purpose = null,}) {
  return _then(GoldSpentEvent(
amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as int,purpose: null == purpose ? _self.purpose : purpose // ignore: cast_nullable_to_non_nullable
as EventGoldPurpose,
  ));
}


}

/// @nodoc


class HabitStreakAchievedEvent extends AnalyticsEvent {
  const HabitStreakAchievedEvent({required this.streakDays}): super._();
  

 final  int streakDays;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitStreakAchievedEventCopyWith<HabitStreakAchievedEvent> get copyWith => _$HabitStreakAchievedEventCopyWithImpl<HabitStreakAchievedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HabitStreakAchievedEvent&&(identical(other.streakDays, streakDays) || other.streakDays == streakDays));
}


@override
int get hashCode => Object.hash(runtimeType,streakDays);

@override
String toString() {
  return 'AnalyticsEvent.habitStreakAchieved(streakDays: $streakDays)';
}


}

/// @nodoc
abstract mixin class $HabitStreakAchievedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $HabitStreakAchievedEventCopyWith(HabitStreakAchievedEvent value, $Res Function(HabitStreakAchievedEvent) _then) = _$HabitStreakAchievedEventCopyWithImpl;
@useResult
$Res call({
 int streakDays
});




}
/// @nodoc
class _$HabitStreakAchievedEventCopyWithImpl<$Res>
    implements $HabitStreakAchievedEventCopyWith<$Res> {
  _$HabitStreakAchievedEventCopyWithImpl(this._self, this._then);

  final HabitStreakAchievedEvent _self;
  final $Res Function(HabitStreakAchievedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? streakDays = null,}) {
  return _then(HabitStreakAchievedEvent(
streakDays: null == streakDays ? _self.streakDays : streakDays // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class PremadeHabitAdoptedEvent extends AnalyticsEvent {
  const PremadeHabitAdoptedEvent({required this.premadeId}): super._();
  

 final  String premadeId;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeHabitAdoptedEventCopyWith<PremadeHabitAdoptedEvent> get copyWith => _$PremadeHabitAdoptedEventCopyWithImpl<PremadeHabitAdoptedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeHabitAdoptedEvent&&(identical(other.premadeId, premadeId) || other.premadeId == premadeId));
}


@override
int get hashCode => Object.hash(runtimeType,premadeId);

@override
String toString() {
  return 'AnalyticsEvent.premadeHabitAdopted(premadeId: $premadeId)';
}


}

/// @nodoc
abstract mixin class $PremadeHabitAdoptedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $PremadeHabitAdoptedEventCopyWith(PremadeHabitAdoptedEvent value, $Res Function(PremadeHabitAdoptedEvent) _then) = _$PremadeHabitAdoptedEventCopyWithImpl;
@useResult
$Res call({
 String premadeId
});




}
/// @nodoc
class _$PremadeHabitAdoptedEventCopyWithImpl<$Res>
    implements $PremadeHabitAdoptedEventCopyWith<$Res> {
  _$PremadeHabitAdoptedEventCopyWithImpl(this._self, this._then);

  final PremadeHabitAdoptedEvent _self;
  final $Res Function(PremadeHabitAdoptedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? premadeId = null,}) {
  return _then(PremadeHabitAdoptedEvent(
premadeId: null == premadeId ? _self.premadeId : premadeId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ProjectCreatedEvent extends AnalyticsEvent {
  const ProjectCreatedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProjectCreatedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.projectCreated()';
}


}




/// @nodoc


class JournalEntryCreatedEvent extends AnalyticsEvent {
  const JournalEntryCreatedEvent({required this.guidedPromptId}): super._();
  

 final  String? guidedPromptId;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$JournalEntryCreatedEventCopyWith<JournalEntryCreatedEvent> get copyWith => _$JournalEntryCreatedEventCopyWithImpl<JournalEntryCreatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is JournalEntryCreatedEvent&&(identical(other.guidedPromptId, guidedPromptId) || other.guidedPromptId == guidedPromptId));
}


@override
int get hashCode => Object.hash(runtimeType,guidedPromptId);

@override
String toString() {
  return 'AnalyticsEvent.journalEntryCreated(guidedPromptId: $guidedPromptId)';
}


}

/// @nodoc
abstract mixin class $JournalEntryCreatedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $JournalEntryCreatedEventCopyWith(JournalEntryCreatedEvent value, $Res Function(JournalEntryCreatedEvent) _then) = _$JournalEntryCreatedEventCopyWithImpl;
@useResult
$Res call({
 String? guidedPromptId
});




}
/// @nodoc
class _$JournalEntryCreatedEventCopyWithImpl<$Res>
    implements $JournalEntryCreatedEventCopyWith<$Res> {
  _$JournalEntryCreatedEventCopyWithImpl(this._self, this._then);

  final JournalEntryCreatedEvent _self;
  final $Res Function(JournalEntryCreatedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? guidedPromptId = freezed,}) {
  return _then(JournalEntryCreatedEvent(
guidedPromptId: freezed == guidedPromptId ? _self.guidedPromptId : guidedPromptId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc


class SoldierStatsAllocatedEvent extends AnalyticsEvent {
  const SoldierStatsAllocatedEvent({required this.pointsSpent}): super._();
  

 final  int pointsSpent;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SoldierStatsAllocatedEventCopyWith<SoldierStatsAllocatedEvent> get copyWith => _$SoldierStatsAllocatedEventCopyWithImpl<SoldierStatsAllocatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SoldierStatsAllocatedEvent&&(identical(other.pointsSpent, pointsSpent) || other.pointsSpent == pointsSpent));
}


@override
int get hashCode => Object.hash(runtimeType,pointsSpent);

@override
String toString() {
  return 'AnalyticsEvent.soldierStatsAllocated(pointsSpent: $pointsSpent)';
}


}

/// @nodoc
abstract mixin class $SoldierStatsAllocatedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $SoldierStatsAllocatedEventCopyWith(SoldierStatsAllocatedEvent value, $Res Function(SoldierStatsAllocatedEvent) _then) = _$SoldierStatsAllocatedEventCopyWithImpl;
@useResult
$Res call({
 int pointsSpent
});




}
/// @nodoc
class _$SoldierStatsAllocatedEventCopyWithImpl<$Res>
    implements $SoldierStatsAllocatedEventCopyWith<$Res> {
  _$SoldierStatsAllocatedEventCopyWithImpl(this._self, this._then);

  final SoldierStatsAllocatedEvent _self;
  final $Res Function(SoldierStatsAllocatedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pointsSpent = null,}) {
  return _then(SoldierStatsAllocatedEvent(
pointsSpent: null == pointsSpent ? _self.pointsSpent : pointsSpent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class AvatarStatsAllocatedEvent extends AnalyticsEvent {
  const AvatarStatsAllocatedEvent({required this.pointsSpent}): super._();
  

 final  int pointsSpent;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarStatsAllocatedEventCopyWith<AvatarStatsAllocatedEvent> get copyWith => _$AvatarStatsAllocatedEventCopyWithImpl<AvatarStatsAllocatedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarStatsAllocatedEvent&&(identical(other.pointsSpent, pointsSpent) || other.pointsSpent == pointsSpent));
}


@override
int get hashCode => Object.hash(runtimeType,pointsSpent);

@override
String toString() {
  return 'AnalyticsEvent.avatarStatsAllocated(pointsSpent: $pointsSpent)';
}


}

/// @nodoc
abstract mixin class $AvatarStatsAllocatedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $AvatarStatsAllocatedEventCopyWith(AvatarStatsAllocatedEvent value, $Res Function(AvatarStatsAllocatedEvent) _then) = _$AvatarStatsAllocatedEventCopyWithImpl;
@useResult
$Res call({
 int pointsSpent
});




}
/// @nodoc
class _$AvatarStatsAllocatedEventCopyWithImpl<$Res>
    implements $AvatarStatsAllocatedEventCopyWith<$Res> {
  _$AvatarStatsAllocatedEventCopyWithImpl(this._self, this._then);

  final AvatarStatsAllocatedEvent _self;
  final $Res Function(AvatarStatsAllocatedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pointsSpent = null,}) {
  return _then(AvatarStatsAllocatedEvent(
pointsSpent: null == pointsSpent ? _self.pointsSpent : pointsSpent // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class AvatarClassSelectedEvent extends AnalyticsEvent {
  const AvatarClassSelectedEvent({required this.avatarClass}): super._();
  

 final  String avatarClass;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarClassSelectedEventCopyWith<AvatarClassSelectedEvent> get copyWith => _$AvatarClassSelectedEventCopyWithImpl<AvatarClassSelectedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarClassSelectedEvent&&(identical(other.avatarClass, avatarClass) || other.avatarClass == avatarClass));
}


@override
int get hashCode => Object.hash(runtimeType,avatarClass);

@override
String toString() {
  return 'AnalyticsEvent.avatarClassSelected(avatarClass: $avatarClass)';
}


}

/// @nodoc
abstract mixin class $AvatarClassSelectedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $AvatarClassSelectedEventCopyWith(AvatarClassSelectedEvent value, $Res Function(AvatarClassSelectedEvent) _then) = _$AvatarClassSelectedEventCopyWithImpl;
@useResult
$Res call({
 String avatarClass
});




}
/// @nodoc
class _$AvatarClassSelectedEventCopyWithImpl<$Res>
    implements $AvatarClassSelectedEventCopyWith<$Res> {
  _$AvatarClassSelectedEventCopyWithImpl(this._self, this._then);

  final AvatarClassSelectedEvent _self;
  final $Res Function(AvatarClassSelectedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? avatarClass = null,}) {
  return _then(AvatarClassSelectedEvent(
avatarClass: null == avatarClass ? _self.avatarClass : avatarClass // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class QuestAcceptedEvent extends AnalyticsEvent {
  const QuestAcceptedEvent({required this.hasSoldierPhase}): super._();
  

 final  bool hasSoldierPhase;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuestAcceptedEventCopyWith<QuestAcceptedEvent> get copyWith => _$QuestAcceptedEventCopyWithImpl<QuestAcceptedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuestAcceptedEvent&&(identical(other.hasSoldierPhase, hasSoldierPhase) || other.hasSoldierPhase == hasSoldierPhase));
}


@override
int get hashCode => Object.hash(runtimeType,hasSoldierPhase);

@override
String toString() {
  return 'AnalyticsEvent.questAccepted(hasSoldierPhase: $hasSoldierPhase)';
}


}

/// @nodoc
abstract mixin class $QuestAcceptedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $QuestAcceptedEventCopyWith(QuestAcceptedEvent value, $Res Function(QuestAcceptedEvent) _then) = _$QuestAcceptedEventCopyWithImpl;
@useResult
$Res call({
 bool hasSoldierPhase
});




}
/// @nodoc
class _$QuestAcceptedEventCopyWithImpl<$Res>
    implements $QuestAcceptedEventCopyWith<$Res> {
  _$QuestAcceptedEventCopyWithImpl(this._self, this._then);

  final QuestAcceptedEvent _self;
  final $Res Function(QuestAcceptedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? hasSoldierPhase = null,}) {
  return _then(QuestAcceptedEvent(
hasSoldierPhase: null == hasSoldierPhase ? _self.hasSoldierPhase : hasSoldierPhase // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class BattleStartedEvent extends AnalyticsEvent {
  const BattleStartedEvent({required this.source, required this.squadSize, required this.avatarLevel}): super._();
  

 final  EventBattleSource source;
 final  int squadSize;
 final  int avatarLevel;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BattleStartedEventCopyWith<BattleStartedEvent> get copyWith => _$BattleStartedEventCopyWithImpl<BattleStartedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BattleStartedEvent&&(identical(other.source, source) || other.source == source)&&(identical(other.squadSize, squadSize) || other.squadSize == squadSize)&&(identical(other.avatarLevel, avatarLevel) || other.avatarLevel == avatarLevel));
}


@override
int get hashCode => Object.hash(runtimeType,source,squadSize,avatarLevel);

@override
String toString() {
  return 'AnalyticsEvent.battleStarted(source: $source, squadSize: $squadSize, avatarLevel: $avatarLevel)';
}


}

/// @nodoc
abstract mixin class $BattleStartedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $BattleStartedEventCopyWith(BattleStartedEvent value, $Res Function(BattleStartedEvent) _then) = _$BattleStartedEventCopyWithImpl;
@useResult
$Res call({
 EventBattleSource source, int squadSize, int avatarLevel
});




}
/// @nodoc
class _$BattleStartedEventCopyWithImpl<$Res>
    implements $BattleStartedEventCopyWith<$Res> {
  _$BattleStartedEventCopyWithImpl(this._self, this._then);

  final BattleStartedEvent _self;
  final $Res Function(BattleStartedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? squadSize = null,Object? avatarLevel = null,}) {
  return _then(BattleStartedEvent(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as EventBattleSource,squadSize: null == squadSize ? _self.squadSize : squadSize // ignore: cast_nullable_to_non_nullable
as int,avatarLevel: null == avatarLevel ? _self.avatarLevel : avatarLevel // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class BattleCompletedEvent extends AnalyticsEvent {
  const BattleCompletedEvent({required this.source, required this.result, required this.itemDropped}): super._();
  

 final  EventBattleSource source;
 final  EventBattleResult result;
 final  bool itemDropped;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BattleCompletedEventCopyWith<BattleCompletedEvent> get copyWith => _$BattleCompletedEventCopyWithImpl<BattleCompletedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BattleCompletedEvent&&(identical(other.source, source) || other.source == source)&&(identical(other.result, result) || other.result == result)&&(identical(other.itemDropped, itemDropped) || other.itemDropped == itemDropped));
}


@override
int get hashCode => Object.hash(runtimeType,source,result,itemDropped);

@override
String toString() {
  return 'AnalyticsEvent.battleCompleted(source: $source, result: $result, itemDropped: $itemDropped)';
}


}

/// @nodoc
abstract mixin class $BattleCompletedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $BattleCompletedEventCopyWith(BattleCompletedEvent value, $Res Function(BattleCompletedEvent) _then) = _$BattleCompletedEventCopyWithImpl;
@useResult
$Res call({
 EventBattleSource source, EventBattleResult result, bool itemDropped
});




}
/// @nodoc
class _$BattleCompletedEventCopyWithImpl<$Res>
    implements $BattleCompletedEventCopyWith<$Res> {
  _$BattleCompletedEventCopyWithImpl(this._self, this._then);

  final BattleCompletedEvent _self;
  final $Res Function(BattleCompletedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? source = null,Object? result = null,Object? itemDropped = null,}) {
  return _then(BattleCompletedEvent(
source: null == source ? _self.source : source // ignore: cast_nullable_to_non_nullable
as EventBattleSource,result: null == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as EventBattleResult,itemDropped: null == itemDropped ? _self.itemDropped : itemDropped // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class PasswordResetRequestedEvent extends AnalyticsEvent {
  const PasswordResetRequestedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordResetRequestedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.passwordResetRequested()';
}


}




/// @nodoc


class PasswordChangedEvent extends AnalyticsEvent {
  const PasswordChangedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PasswordChangedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.passwordChanged()';
}


}




/// @nodoc


class EncryptionKeyTransferredEvent extends AnalyticsEvent {
  const EncryptionKeyTransferredEvent({required this.method}): super._();
  

 final  EventKeyTransferMethod method;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EncryptionKeyTransferredEventCopyWith<EncryptionKeyTransferredEvent> get copyWith => _$EncryptionKeyTransferredEventCopyWithImpl<EncryptionKeyTransferredEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EncryptionKeyTransferredEvent&&(identical(other.method, method) || other.method == method));
}


@override
int get hashCode => Object.hash(runtimeType,method);

@override
String toString() {
  return 'AnalyticsEvent.encryptionKeyTransferred(method: $method)';
}


}

/// @nodoc
abstract mixin class $EncryptionKeyTransferredEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $EncryptionKeyTransferredEventCopyWith(EncryptionKeyTransferredEvent value, $Res Function(EncryptionKeyTransferredEvent) _then) = _$EncryptionKeyTransferredEventCopyWithImpl;
@useResult
$Res call({
 EventKeyTransferMethod method
});




}
/// @nodoc
class _$EncryptionKeyTransferredEventCopyWithImpl<$Res>
    implements $EncryptionKeyTransferredEventCopyWith<$Res> {
  _$EncryptionKeyTransferredEventCopyWithImpl(this._self, this._then);

  final EncryptionKeyTransferredEvent _self;
  final $Res Function(EncryptionKeyTransferredEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? method = null,}) {
  return _then(EncryptionKeyTransferredEvent(
method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as EventKeyTransferMethod,
  ));
}


}

/// @nodoc


class AccountDeletedEvent extends AnalyticsEvent {
  const AccountDeletedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountDeletedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.accountDeleted()';
}


}




/// @nodoc


class AccountResetEvent extends AnalyticsEvent {
  const AccountResetEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AccountResetEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.accountReset()';
}


}




/// @nodoc


class RemoteResetAppliedEvent extends AnalyticsEvent {
  const RemoteResetAppliedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoteResetAppliedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.remoteResetApplied()';
}


}




/// @nodoc


class RemoteAccountDeletionDetectedEvent extends AnalyticsEvent {
  const RemoteAccountDeletionDetectedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RemoteAccountDeletionDetectedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.remoteAccountDeletionDetected()';
}


}




/// @nodoc


class ShopItemPurchasedEvent extends AnalyticsEvent {
  const ShopItemPurchasedEvent({required this.rarity, required this.price}): super._();
  

 final  ItemRarity rarity;
 final  int price;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShopItemPurchasedEventCopyWith<ShopItemPurchasedEvent> get copyWith => _$ShopItemPurchasedEventCopyWithImpl<ShopItemPurchasedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ShopItemPurchasedEvent&&(identical(other.rarity, rarity) || other.rarity == rarity)&&(identical(other.price, price) || other.price == price));
}


@override
int get hashCode => Object.hash(runtimeType,rarity,price);

@override
String toString() {
  return 'AnalyticsEvent.shopItemPurchased(rarity: $rarity, price: $price)';
}


}

/// @nodoc
abstract mixin class $ShopItemPurchasedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $ShopItemPurchasedEventCopyWith(ShopItemPurchasedEvent value, $Res Function(ShopItemPurchasedEvent) _then) = _$ShopItemPurchasedEventCopyWithImpl;
@useResult
$Res call({
 ItemRarity rarity, int price
});




}
/// @nodoc
class _$ShopItemPurchasedEventCopyWithImpl<$Res>
    implements $ShopItemPurchasedEventCopyWith<$Res> {
  _$ShopItemPurchasedEventCopyWithImpl(this._self, this._then);

  final ShopItemPurchasedEvent _self;
  final $Res Function(ShopItemPurchasedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? rarity = null,Object? price = null,}) {
  return _then(ShopItemPurchasedEvent(
rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as ItemRarity,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class InsufficientGoldEvent extends AnalyticsEvent {
  const InsufficientGoldEvent({required this.requiredAmount, required this.currentAmount}): super._();
  

 final  int requiredAmount;
 final  int currentAmount;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InsufficientGoldEventCopyWith<InsufficientGoldEvent> get copyWith => _$InsufficientGoldEventCopyWithImpl<InsufficientGoldEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InsufficientGoldEvent&&(identical(other.requiredAmount, requiredAmount) || other.requiredAmount == requiredAmount)&&(identical(other.currentAmount, currentAmount) || other.currentAmount == currentAmount));
}


@override
int get hashCode => Object.hash(runtimeType,requiredAmount,currentAmount);

@override
String toString() {
  return 'AnalyticsEvent.insufficientGold(requiredAmount: $requiredAmount, currentAmount: $currentAmount)';
}


}

/// @nodoc
abstract mixin class $InsufficientGoldEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $InsufficientGoldEventCopyWith(InsufficientGoldEvent value, $Res Function(InsufficientGoldEvent) _then) = _$InsufficientGoldEventCopyWithImpl;
@useResult
$Res call({
 int requiredAmount, int currentAmount
});




}
/// @nodoc
class _$InsufficientGoldEventCopyWithImpl<$Res>
    implements $InsufficientGoldEventCopyWith<$Res> {
  _$InsufficientGoldEventCopyWithImpl(this._self, this._then);

  final InsufficientGoldEvent _self;
  final $Res Function(InsufficientGoldEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? requiredAmount = null,Object? currentAmount = null,}) {
  return _then(InsufficientGoldEvent(
requiredAmount: null == requiredAmount ? _self.requiredAmount : requiredAmount // ignore: cast_nullable_to_non_nullable
as int,currentAmount: null == currentAmount ? _self.currentAmount : currentAmount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ItemEquippedEvent extends AnalyticsEvent {
  const ItemEquippedEvent({required this.slot, required this.rarity}): super._();
  

 final  EquipmentSlot slot;
 final  ItemRarity rarity;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ItemEquippedEventCopyWith<ItemEquippedEvent> get copyWith => _$ItemEquippedEventCopyWithImpl<ItemEquippedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ItemEquippedEvent&&(identical(other.slot, slot) || other.slot == slot)&&(identical(other.rarity, rarity) || other.rarity == rarity));
}


@override
int get hashCode => Object.hash(runtimeType,slot,rarity);

@override
String toString() {
  return 'AnalyticsEvent.itemEquipped(slot: $slot, rarity: $rarity)';
}


}

/// @nodoc
abstract mixin class $ItemEquippedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $ItemEquippedEventCopyWith(ItemEquippedEvent value, $Res Function(ItemEquippedEvent) _then) = _$ItemEquippedEventCopyWithImpl;
@useResult
$Res call({
 EquipmentSlot slot, ItemRarity rarity
});




}
/// @nodoc
class _$ItemEquippedEventCopyWithImpl<$Res>
    implements $ItemEquippedEventCopyWith<$Res> {
  _$ItemEquippedEventCopyWithImpl(this._self, this._then);

  final ItemEquippedEvent _self;
  final $Res Function(ItemEquippedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? slot = null,Object? rarity = null,}) {
  return _then(ItemEquippedEvent(
slot: null == slot ? _self.slot : slot // ignore: cast_nullable_to_non_nullable
as EquipmentSlot,rarity: null == rarity ? _self.rarity : rarity // ignore: cast_nullable_to_non_nullable
as ItemRarity,
  ));
}


}

/// @nodoc


class AchievementUnlockedEvent extends AnalyticsEvent {
  const AchievementUnlockedEvent({required this.achievementId, required this.category}): super._();
  

 final  String achievementId;
 final  AchievementCategory category;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AchievementUnlockedEventCopyWith<AchievementUnlockedEvent> get copyWith => _$AchievementUnlockedEventCopyWithImpl<AchievementUnlockedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AchievementUnlockedEvent&&(identical(other.achievementId, achievementId) || other.achievementId == achievementId)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,achievementId,category);

@override
String toString() {
  return 'AnalyticsEvent.achievementUnlocked(achievementId: $achievementId, category: $category)';
}


}

/// @nodoc
abstract mixin class $AchievementUnlockedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $AchievementUnlockedEventCopyWith(AchievementUnlockedEvent value, $Res Function(AchievementUnlockedEvent) _then) = _$AchievementUnlockedEventCopyWithImpl;
@useResult
$Res call({
 String achievementId, AchievementCategory category
});




}
/// @nodoc
class _$AchievementUnlockedEventCopyWithImpl<$Res>
    implements $AchievementUnlockedEventCopyWith<$Res> {
  _$AchievementUnlockedEventCopyWithImpl(this._self, this._then);

  final AchievementUnlockedEvent _self;
  final $Res Function(AchievementUnlockedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? achievementId = null,Object? category = null,}) {
  return _then(AchievementUnlockedEvent(
achievementId: null == achievementId ? _self.achievementId : achievementId // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as AchievementCategory,
  ));
}


}

/// @nodoc


class ChecklistStartedEvent extends AnalyticsEvent {
  const ChecklistStartedEvent(): super._();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChecklistStartedEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AnalyticsEvent.checklistStarted()';
}


}




/// @nodoc


class ChecklistItemCompletedEvent extends AnalyticsEvent {
  const ChecklistItemCompletedEvent({required this.item, required this.stepNumber, required this.totalCompleted, required this.hoursSinceAccountCreated}): super._();
  

 final  ChecklistItemType item;
 final  int stepNumber;
 final  int totalCompleted;
 final  int hoursSinceAccountCreated;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChecklistItemCompletedEventCopyWith<ChecklistItemCompletedEvent> get copyWith => _$ChecklistItemCompletedEventCopyWithImpl<ChecklistItemCompletedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChecklistItemCompletedEvent&&(identical(other.item, item) || other.item == item)&&(identical(other.stepNumber, stepNumber) || other.stepNumber == stepNumber)&&(identical(other.totalCompleted, totalCompleted) || other.totalCompleted == totalCompleted)&&(identical(other.hoursSinceAccountCreated, hoursSinceAccountCreated) || other.hoursSinceAccountCreated == hoursSinceAccountCreated));
}


@override
int get hashCode => Object.hash(runtimeType,item,stepNumber,totalCompleted,hoursSinceAccountCreated);

@override
String toString() {
  return 'AnalyticsEvent.checklistItemCompleted(item: $item, stepNumber: $stepNumber, totalCompleted: $totalCompleted, hoursSinceAccountCreated: $hoursSinceAccountCreated)';
}


}

/// @nodoc
abstract mixin class $ChecklistItemCompletedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $ChecklistItemCompletedEventCopyWith(ChecklistItemCompletedEvent value, $Res Function(ChecklistItemCompletedEvent) _then) = _$ChecklistItemCompletedEventCopyWithImpl;
@useResult
$Res call({
 ChecklistItemType item, int stepNumber, int totalCompleted, int hoursSinceAccountCreated
});




}
/// @nodoc
class _$ChecklistItemCompletedEventCopyWithImpl<$Res>
    implements $ChecklistItemCompletedEventCopyWith<$Res> {
  _$ChecklistItemCompletedEventCopyWithImpl(this._self, this._then);

  final ChecklistItemCompletedEvent _self;
  final $Res Function(ChecklistItemCompletedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? item = null,Object? stepNumber = null,Object? totalCompleted = null,Object? hoursSinceAccountCreated = null,}) {
  return _then(ChecklistItemCompletedEvent(
item: null == item ? _self.item : item // ignore: cast_nullable_to_non_nullable
as ChecklistItemType,stepNumber: null == stepNumber ? _self.stepNumber : stepNumber // ignore: cast_nullable_to_non_nullable
as int,totalCompleted: null == totalCompleted ? _self.totalCompleted : totalCompleted // ignore: cast_nullable_to_non_nullable
as int,hoursSinceAccountCreated: null == hoursSinceAccountCreated ? _self.hoursSinceAccountCreated : hoursSinceAccountCreated // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ChecklistCompletedEvent extends AnalyticsEvent {
  const ChecklistCompletedEvent({required this.durationHours}): super._();
  

 final  int durationHours;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChecklistCompletedEventCopyWith<ChecklistCompletedEvent> get copyWith => _$ChecklistCompletedEventCopyWithImpl<ChecklistCompletedEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChecklistCompletedEvent&&(identical(other.durationHours, durationHours) || other.durationHours == durationHours));
}


@override
int get hashCode => Object.hash(runtimeType,durationHours);

@override
String toString() {
  return 'AnalyticsEvent.checklistCompleted(durationHours: $durationHours)';
}


}

/// @nodoc
abstract mixin class $ChecklistCompletedEventCopyWith<$Res> implements $AnalyticsEventCopyWith<$Res> {
  factory $ChecklistCompletedEventCopyWith(ChecklistCompletedEvent value, $Res Function(ChecklistCompletedEvent) _then) = _$ChecklistCompletedEventCopyWithImpl;
@useResult
$Res call({
 int durationHours
});




}
/// @nodoc
class _$ChecklistCompletedEventCopyWithImpl<$Res>
    implements $ChecklistCompletedEventCopyWith<$Res> {
  _$ChecklistCompletedEventCopyWithImpl(this._self, this._then);

  final ChecklistCompletedEvent _self;
  final $Res Function(ChecklistCompletedEvent) _then;

/// Create a copy of AnalyticsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? durationHours = null,}) {
  return _then(ChecklistCompletedEvent(
durationHours: null == durationHours ? _self.durationHours : durationHours // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
