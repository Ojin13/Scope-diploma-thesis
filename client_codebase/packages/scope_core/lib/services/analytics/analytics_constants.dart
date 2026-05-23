// Firebase Analytics name rules:
// event and param names: 1-40 chars, letter first, alphanumeric + underscores.
// param values: up to 100 chars for strings.
abstract final class AnalyticsConstants {
  // Event names

  static const String signOut = 'sign_out';

  static const String accountLinked = 'account_linked';

  // Habit events

  static const String habitCompletionLogged = 'habit_completion_logged';

  static const String habitCreated = 'habit_created';

  static const String habitDeleted = 'habit_deleted';

  static const String habitArchived = 'habit_archived';

  // Task events

  static const String taskCompleted = 'task_completed';

  static const String taskCreated = 'task_created';

  static const String taskDeleted = 'task_deleted';

  // Goal events

  static const String goalCompleted = 'goal_completed';

  static const String goalCreated = 'goal_created';

  static const String premadeGoalStarted = 'premade_goal_started';

  static const String premadeSubGoalUnlocked = 'premade_sub_goal_unlocked';

  static const String goalDeleted = 'goal_deleted';

  // Gamification events

  static const String goldSpent = 'gold_spent';

  static const String habitStreakAchieved = 'habit_streak_achieved';

  static const String premadeHabitAdopted = 'premade_habit_adopted';

  // Project events

  static const String projectCreated = 'project_created';

  // Journal events

  static const String journalEntryCreated = 'journal_entry_created';

  // Soldier events

  static const String soldierStatsAllocated = 'soldier_stats_allocated';

  static const String avatarStatsAllocated = 'avatar_stats_allocated';

  static const String avatarClassSelected = 'avatar_class_selected';

  // Adventure / quest / battle events

  static const String questAccepted = 'quest_accepted';

  static const String battleStarted = 'battle_started';

  static const String battleCompleted = 'battle_completed';

  // Account management events

  static const String passwordResetRequested = 'password_reset_requested';

  static const String passwordChanged = 'password_changed';

  static const String encryptionKeyTransferred = 'encryption_key_transferred';

  static const String accountDeleted = 'account_deleted';

  static const String accountReset = 'account_reset';

  static const String remoteResetApplied = 'remote_reset_applied';

  static const String remoteAccountDeletionDetected =
      'remote_account_deletion_detected';

  // Economy events

  static const String shopItemPurchased = 'shop_item_purchased';

  static const String insufficientGold = 'insufficient_gold';

  static const String itemEquipped = 'item_equipped';

  // Retention events

  static const String achievementUnlocked = 'achievement_unlocked';

  // Checklist events

  static const String checklistStarted = 'checklist_started';

  static const String checklistItemCompleted = 'checklist_item_completed';

  static const String checklistCompleted = 'checklist_completed';

  // User properties

  static const String userPropGender = 'gender';

  static const String userPropBirthYear = 'birth_year';

  // Used to segment every other event by activated vs not activated users.
  static const String userPropChecklistCompleted = 'checklist_completed';

  // knight/wizard/archer/rogue or 'none' when not picked yet.
  static const String userPropAvatarClass = 'avatar_class';

  // Raw integer string. Used as a progression cohort dimension.
  static const String userPropAvatarLevel = 'avatar_level';

  // Default parameter names

  // Attached to every event so debug traffic can be filtered out.
  static const String paramEnvironment = 'environment';

  static const String paramPreviousMethod = 'previous_method';

  static const String paramNewMethod = 'new_method';

  // Habit params

  static const String paramStreakDays = 'streak_days';

  static const String paramIsPast = 'is_past';

  static const String paramHasPremade = 'has_premade';

  static const String paramHabitCategory = 'habit_category';

  static const String paramIsBadHabit = 'is_bad_habit';

  // perDay / perWeek / perMonth. Lets us compare retention across cadence.
  static const String paramGoalIntervalType = 'goal_interval_type';

  // Task params

  static const String paramHadSubtasks = 'had_subtasks';

  static const String paramLinkedToGoal = 'linked_to_goal';

  static const String paramLinkedToProject = 'linked_to_project';

  // Goal params

  static const String paramHadSubGoals = 'had_sub_goals';

  static const String paramDaysToComplete = 'days_to_complete';

  static const String paramHasSubGoals = 'has_sub_goals';

  static const String paramGoalCategory = 'goal_category';

  static const String paramTimePeriodType = 'time_period_type';

  // Gamification params

  static const String paramAmount = 'amount';

  static const String paramPurpose = 'purpose';

  static const String paramPremadeId = 'premade_id';

  // Secondary feature params

  static const String paramGuidedPromptId = 'guided_prompt_id';

  static const String paramPointsSpent = 'points_spent';

  static const String paramAvatarClass = 'avatar_class';

  static const String paramNewLevel = 'new_level';

  static const String paramPeriodType = 'period_type';

  static const String paramTransferMethod = 'transfer_method';

  // Adventure / quest / battle params

  static const String paramBattleResult = 'battle_result';

  static const String paramBattleSource = 'battle_source';

  static const String paramHasSoldierPhase = 'has_soldier_phase';

  static const String paramSquadSize = 'squad_size';

  static const String paramAvatarLevel = 'avatar_level';

  static const String paramItemDropped = 'item_dropped';

  // Economy params

  static const String paramItemRarity = 'item_rarity';

  static const String paramPrice = 'price';

  static const String paramRequiredAmount = 'required_amount';

  static const String paramCurrentAmount = 'current_amount';

  static const String paramEquipmentSlot = 'equipment_slot';

  // Retention params

  static const String paramAchievementId = 'achievement_id';

  static const String paramAchievementCategory = 'achievement_category';

  // Checklist params

  // Matches ChecklistItemType.name.
  static const String paramChecklistItem = 'checklist_item';

  // 1-based display order, for funnel ordering.
  static const String paramStepNumber = 'step_number';

  // Running total including the item that triggered the event.
  static const String paramTotalCompleted = 'total_completed';

  static const String paramHoursSinceAccountCreated =
      'hours_since_account_created';

  // Total time from account creation to full checklist completion.
  static const String paramDurationHours = 'duration_hours';
}

enum EventAuthMethod {
  email,
  anonymous,
  google,
  apple,
}

enum EventHabitType {
  numeric,
  boolean,
  timer,
  badHabit,
}

enum EventExperienceSource {
  habitCompletion,
  goalCompletion,
  goldReward,
  soldierAction,
}

enum EventGoldSource {
  habitCompletion,
  goalCompletion,
  reward,
}

enum EventGoldPurpose {
  pastHabitLog,
  shopPurchase,
  itemSale,
  other,
}

enum EventPeriodType {
  daily,
  weekly,
  monthly,
  yearly,
}

enum EventKeyTransferMethod {
  qrCode,
  recoveryCode,
  pin,
}

enum EventBattleSource {
  quest,
  dungeon,
  arena,
}

enum EventBattleResult {
  victory,
  defeat,
}
