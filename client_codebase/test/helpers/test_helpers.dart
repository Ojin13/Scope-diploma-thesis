import 'package:cryptography/cryptography.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/goals/domain/usecases/notification/retrospection_context.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/tasks/task_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';

import 'fakes.dart';

export 'builders/adventure_quest_builder.dart';
export 'builders/app_user_builder.dart';
export 'builders/dto_builders.dart';
export 'builders/goal_builder.dart';
export 'builders/habit_builder.dart';
export 'builders/habit_completion_log_builder.dart';
export 'builders/habit_interval_builder.dart';
export 'builders/habit_unit_builder.dart';
export 'builders/infocard_builder.dart';
export 'builders/journal_entry_builder.dart';
export 'builders/key_transfer_builders.dart';
export 'builders/premade_goal_builder.dart';
export 'builders/premade_habit_builder.dart';
export 'builders/premade_task_builder.dart';
export 'builders/project_builder.dart';
export 'builders/soldier_builder.dart';
export 'builders/task_builder.dart';
export 'builders/time_period_builder.dart';
export 'fakes.dart';
export 'mocks.dart';

// Call in setUpAll to set up the test environment.
void initTestEnvironment() {
  LoggerService.isTestMode = true;
  EncryptionService.secureRandom = SecureRandom.forTesting();
  _registerAllFallbackValues();
}

void _registerAllFallbackValues() {
  registerFallbackValue(TimePeriodType.day);
  registerFallbackValue(TaskPriorityType.normal);
  registerFallbackValue(UserEventType.grantReward);
  registerFallbackValue(RewardReason.pastHabitCompletion);
  registerFallbackValue(ChecklistItemType.createCustomHabit);
  registerFallbackValue(RetrospectionContext.month);
  registerFallbackValue(DateTime(2025));

  registerFallbackValue(NoParams());

  registerFallbackValue(FakeChecklistItem());
  registerFallbackValue(FakeTask());
  registerFallbackValue(FakeGoal());
  registerFallbackValue(FakeInfocard());
  registerFallbackValue(FakeTimePeriod());
  registerFallbackValue(FakeAppUser());
  registerFallbackValue(FakeHabit());
  registerFallbackValue(FakeHabitUnit());
  registerFallbackValue(FakeHabitInterval());
  registerFallbackValue(FakeHabitCompletionLog());
  registerFallbackValue(FakeJournalEntry());
  registerFallbackValue(FakeSoldier());
  registerFallbackValue(FakeUserEvent());
  registerFallbackValue(FakeUserAchievement());
  registerFallbackValue(FakeDailyShopItem());
  registerFallbackValue(FakeAdventureQuest());
  registerFallbackValue(FakeInventoryEntry());
  registerFallbackValue(FakeItemInstance());

  registerFallbackValue(FakeTaskCreationDto());
  registerFallbackValue(FakeTaskModificationDto());
  registerFallbackValue(FakeTaskCompletionDto());
  registerFallbackValue(FakeDeleteTaskDto());
  registerFallbackValue(FakeChangeParentTaskDto());
  registerFallbackValue(FakeChangeTaskDeadlineDto());

  registerFallbackValue(FakeGoalCreationDto());
  registerFallbackValue(FakeGoalUpdateDto());
  registerFallbackValue(FakeGoalCompletionDto());
  registerFallbackValue(FakeDeleteGoalDto());
  registerFallbackValue(FakeLinkTaskToGoalDto());
  registerFallbackValue(FakeActivateGoalLinkedHabitDto());
  registerFallbackValue(FakeCreateNextSubGoalDto());

  registerFallbackValue(FakeJournalEntryCreationDto());
  registerFallbackValue(FakeJournalEntryUpdateDto());

  registerFallbackValue(FakeSoldierUpdateDto());
  registerFallbackValue(FakeApplyStatsDto());

  registerFallbackValue(FakePremadeHabit());

  registerFallbackValue(FakeHabitCreationDto());
  registerFallbackValue(FakeHabitModificationDto());
  registerFallbackValue(FakeHabitCompletionLogDto());
  registerFallbackValue(FakePublishHabitDto());
  registerFallbackValue(FakeUpdatePublishedHabitDto());
  registerFallbackValue(FakeUpdateHabitBannerDto());

  registerFallbackValue(FakeUpdatePublishedHabitRequestDto());

  registerFallbackValue(FakeBaseModel());

  registerFallbackValue(FakeKeyTransferPayload());
  registerFallbackValue(FakeCompleteKeyTransferParams());

  registerFallbackValue(FakeProject());

  registerFallbackValue(FakeDeleteProjectDto());
  registerFallbackValue(FakeProjectUpdateDto());

  registerFallbackValue(FakePremadeGoal());
  registerFallbackValue(FakePremadeTask());

  registerFallbackValue(FakeClonePremadeGoalDto());

  registerFallbackValue(
    const ItemTemplate(
      templateId: 'fallback',
      name: 'Fallback Item',
      description: '',
      itemType: ItemType.weapon,
      statWeights: {'attackPower': 1.0},
      imagePath: '',
    ),
  );
  registerFallbackValue(ItemRarity.common);

  registerFallbackValue(AdventureQuestTier.bossFightOnly);

  // AnalyticsEvent is sealed, register a concrete variant.
  registerFallbackValue(const AnalyticsEvent.signOut());
}
