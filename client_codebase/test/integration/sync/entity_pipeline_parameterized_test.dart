import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/achievements/data/data_source_factories/user_achievement_source_factory.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_monster_source_factory.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_source_factory.dart';
import 'package:scope/features/arena/data/data_source_factories/arena_fight_source_factory.dart';
import 'package:scope/features/battle/data/data_source_factories/dungeon_fight_source_factory.dart';
import 'package:scope/features/checklist/data/data_source_factories/checklist_item_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_habit_connector_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/infocard_source_factory.dart';
import 'package:scope/features/goals/data/data_source_factories/task_goal_connector_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_log_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_completion_projection_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_interval_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_source_factory.dart';
import 'package:scope/features/habits/data/data_source_factories/habit_unit_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/equipped_item_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/inventory_source_factory.dart';
import 'package:scope/features/inventory/data/data_source_factories/item_instance_source_factory.dart';
import 'package:scope/features/journal/data/data_source_factories/journal_entry_source_factory.dart';
import 'package:scope/features/projects/data/data_source_factories/project_source_factory.dart';
import 'package:scope/features/shop/data/data_source_factories/daily_shop_item_source_factory.dart';
import 'package:scope/features/soldiers/data/data_source_factories/soldier_source_factory.dart';
import 'package:scope/features/tasks/data/data_source_factories/task_source_factory.dart';
import 'package:scope/features/wishlist/data/data_source_factories/wishlist_item_source_factory.dart';
import 'package:scope_core/layers/data/local/data_source_factories/time_period_source_factory.dart';
import 'package:scope_core/layers/data/remote/dto/sync/request/sync_changes_request_dto.dart';
import 'package:scope_core/scope_core.dart';

import 'helpers/entity_flow_cases.dart';
import 'helpers/sync_integration_test_harness.dart';

void main() {
  late SyncIntegrationTestHarness h;

  setUp(() async {
    h = SyncIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  test(
    'Sync pipeline routes every synced entity through collect → send → '
    'receive → upsert correctly',
    () async {
      // Catches a shrinking suite if a descriptor gets dropped silently.
      expect(
        allEntityFlowCases.length,
        38,
        reason:
            'Expected 38 synced entities but found '
            '${allEntityFlowCases.length}. If an adapter was added or '
            'removed, update this count and add/remove the descriptor in '
            'entity_flow_cases.dart.',
      );

      for (var i = 0; i < allEntityFlowCases.length; i++) {
        final entityCase = allEntityFlowCases[i];
        final id = 'flow-${entityCase.name}';
        // Monotonic per-iteration so lastSyncTime keeps advancing.
        final serverTime = DateTime.utc(2025, 7).add(Duration(minutes: i));

        if (entityCase.sendsToServer) {
          await entityCase.seedPendingRow(h, id);
        }

        final dto = entityCase.buildServerResponseDto(id);
        final response = entityCase.installInResponse(
          h.buildEmptyResponse(syncPerformedAt: serverTime),
          dto,
        );
        h.stubSyncSuccess(response);

        final result = await h.runSync();
        expect(
          result,
          isA<Success<void>>(),
          reason:
              '${entityCase.name}: sync failed unexpectedly '
              '(iteration $i)',
        );

        final request = h.lastSyncRequest;
        expect(
          request,
          isNotNull,
          reason: '${entityCase.name}: no request captured',
        );

        if (entityCase.sendsToServer) {
          final containsPending = _requestContainsEntityWithId(
            request!,
            entityCase.dataSourceKey,
            id,
          );
          expect(
            containsPending,
            isTrue,
            reason:
                '${entityCase.name}: pending row $id was not in the '
                'outgoing request (dataSourceKey=${entityCase.dataSourceKey})',
          );
        }

        final rowState = await entityCase.readRow(h, id);
        expect(
          rowState,
          isNotNull,
          reason: '${entityCase.name}: row $id missing after sync',
        );
        expect(
          rowState!.needsSync,
          isFalse,
          reason:
              '${entityCase.name}: needsSync not cleared for row $id '
              'after successful sync',
        );
      }
    },
  );
}

// True if the outgoing sync request contains an entity with id under the
// list keyed by dataSourceKey. Extend the switch for new adapters.
bool _requestContainsEntityWithId(
  SyncChangesRequestDto request,
  String dataSourceKey,
  String id,
) {
  bool has(List<Object> list) => list.any((e) => (e as dynamic).id == id);

  if (dataSourceKey == TaskSourceFactory.dataSourceKey) {
    return has(request.tasksForSync);
  }
  if (dataSourceKey == TimePeriodSourceFactory.dataSourceKey) {
    return has(request.timePeriodsForSync);
  }
  if (dataSourceKey == HabitSourceFactory.dataSourceKey) {
    return has(request.habitsForSync);
  }
  if (dataSourceKey == HabitUnitSourceFactory.dataSourceKey) {
    return has(request.habitUnitsForSync);
  }
  if (dataSourceKey == HabitIntervalSourceFactory.dataSourceKey) {
    return has(request.habitIntervalsForSync);
  }
  if (dataSourceKey == HabitCompletionLogSourceFactory.dataSourceKey) {
    return has(request.habitCompletionLogsForSync);
  }
  if (dataSourceKey == HabitCompletionProjectionSourceFactory.dataSourceKey) {
    return has(request.habitCompletionProjectionsForSync);
  }
  if (dataSourceKey == SoldierSourceFactory.dataSourceKey) {
    return has(request.soldiersForSync);
  }
  if (dataSourceKey == JournalEntrySourceFactory.dataSourceKey) {
    return has(request.journalEntriesForSync);
  }
  if (dataSourceKey == GoalSourceFactory.dataSourceKey) {
    return has(request.goalsForSync);
  }
  if (dataSourceKey == ProjectSourceFactory.dataSourceKey) {
    return has(request.projectsForSync);
  }
  if (dataSourceKey == ChecklistItemSourceFactory.dataSourceKey) {
    return has(request.checklistItemsForSync);
  }
  if (dataSourceKey == GoalHabitConnectorSourceFactory.dataSourceKey) {
    return has(request.goalHabitConnectorsForSync);
  }
  if (dataSourceKey == TaskGoalConnectorSourceFactory.dataSourceKey) {
    return has(request.taskGoalConnectorsForSync);
  }
  if (dataSourceKey == InfocardSourceFactory.dataSourceKey) {
    return has(request.infocardsForSync);
  }
  if (dataSourceKey == UserAchievementSourceFactory.dataSourceKey) {
    return has(request.userAchievementsForSync);
  }
  if (dataSourceKey == ItemInstanceSourceFactory.dataSourceKey) {
    return has(request.itemInstancesForSync);
  }
  if (dataSourceKey == InventorySourceFactory.dataSourceKey) {
    return has(request.inventoryEntriesForSync);
  }
  if (dataSourceKey == EquippedItemSourceFactory.dataSourceKey) {
    return has(request.equippedItemsForSync);
  }
  if (dataSourceKey == DailyShopItemSourceFactory.dataSourceKey) {
    return has(request.dailyShopItemsForSync);
  }
  if (dataSourceKey == WishlistItemSourceFactory.dataSourceKey) {
    return has(request.wishlistItemsForSync);
  }
  if (dataSourceKey == AdventureQuestSourceFactory.dataSourceKey) {
    return has(request.adventureQuestsForSync);
  }
  if (dataSourceKey == AdventureQuestMonsterSourceFactory.dataSourceKey) {
    return has(request.adventureQuestMonstersForSync);
  }
  if (dataSourceKey == ArenaFightSourceFactory.dataSourceKey) {
    return has(request.arenaFightsForSync);
  }
  if (dataSourceKey == DungeonFightSourceFactory.dataSourceKey) {
    return has(request.dungeonFightsForSync);
  }
  throw StateError(
    'Unknown dataSourceKey "$dataSourceKey" - add a branch to '
    '_requestContainsEntityWithId or mark the entity as '
    'sendsToServer=false if it is receive-only.',
  );
}
