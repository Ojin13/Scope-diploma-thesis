import 'package:drift/drift.dart' hide isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_intervals_table.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_units_table.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/remote/dto/goals/goal_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_interval_dto.dart';
import 'package:scope_core/layers/data/remote/dto/habits/habit_unit_dto.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/layers/data/remote/dto/time_periods/time_period_dto.dart';
import 'package:scope_core/scope_core.dart';

import 'helpers/sync_integration_test_harness.dart';

void main() {
  late SyncIntegrationTestHarness h;

  setUp(() async {
    h = SyncIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('Sync conflict resolution, client behavior', () {
    // The client blindly upserts whatever the server returns. These tests
    // pin that behaviour for tombstoning, resurrecting, server overrides,
    // and out-of-order FK dependencies in one response.

    test(
      'Scenario A: live row becomes a tombstone when server says isDeleted',
      () async {
        await h.database
            .into(h.database.tasksTable)
            .insert(
              TasksTableCompanion.insert(
                id: 'task-to-delete',
                name: 'name',
                description: 'desc',
                timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 15)),
                updatedAtUtc: DateTime.utc(2025, 6, 15),
                needsSync: const Value(false),
                isDeleted: const Value(false),
              ),
            );

        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'task-to-delete',
              name: 'name',
              description: 'desc',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: true,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        final row = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('task-to-delete'))).getSingleOrNull();

        expect(row, isNotNull, reason: 'Row should still exist as tombstone');
        expect(
          row!.isDeleted,
          isTrue,
          reason: 'Server tombstone should have replaced live local row',
        );
        expect(
          row.needsSync,
          isFalse,
          reason: 'Upserted row should not be pending re-sync',
        );
      },
    );

    test(
      'Scenario B: tombstone becomes live when server says isDeleted=false',
      () async {
        await h.database
            .into(h.database.tasksTable)
            .insert(
              TasksTableCompanion.insert(
                id: 'task-to-resurrect',
                name: 'name',
                description: 'desc',
                timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 15)),
                updatedAtUtc: DateTime.utc(2025, 6, 15),
                needsSync: const Value(false),
                isDeleted: const Value(true),
              ),
            );

        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'task-to-resurrect',
              name: 'name',
              description: 'desc',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        final row = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('task-to-resurrect'))).getSingleOrNull();

        expect(row, isNotNull);
        expect(
          row!.isDeleted,
          isFalse,
          reason: 'Server-side "alive" should have resurrected local tombstone',
        );
      },
    );

    test(
      'Scenario C: server overrides local edit',
      () async {
        await h.database
            .into(h.database.tasksTable)
            .insert(
              TasksTableCompanion.insert(
                id: 'task-to-override',
                name: 'Alice',
                description: 'desc',
                timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 15)),
                updatedAtUtc: DateTime.utc(2025, 6, 15),
                needsSync: const Value(true),
                isDeleted: const Value(false),
              ),
            );

        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'task-to-override',
              name: 'Bob',
              description: 'desc',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        expect(
          h.lastSyncRequest!.tasksForSync.any((t) => t.name == 'Alice'),
          isTrue,
          reason: 'Client should have sent the pending local edit to server',
        );

        final row = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('task-to-override'))).getSingleOrNull();

        expect(row, isNotNull);
        expect(row!.name, 'Bob', reason: 'Server value should win');
        expect(
          row.needsSync,
          isFalse,
          reason: 'Server response clears the pending flag',
        );
      },
    );

    test(
      'Scenario D: two response rows pointing at the same existing FK',
      () async {
        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'task-1',
              name: 'task one',
              description: '',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
            TaskDto(
              id: 'task-2',
              name: 'task two',
              description: '',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        final rows = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.isIn(['task-1', 'task-2']))).get();

        expect(rows, hasLength(2));
        expect(
          rows.every(
            (r) =>
                r.timePeriodId == SyncIntegrationTestHarness.kSeedTimePeriodId,
          ),
          isTrue,
          reason: 'Both tasks should point at the same existing time period',
        );
      },
    );

    test(
      'Scenario E: new Goal pointing at a new TimePeriod in the same batch',
      () async {
        // Goal upserts before TimePeriod by adapter order. Deferred FKs
        // let the transaction commit because both rows exist by then.
        const newTimePeriodId = 'new-tp';
        const newGoalId = 'new-goal';

        final response = h.buildEmptyResponse().copyWith(
          syncedTimePeriods: [
            TimePeriodDto(
              id: newTimePeriodId,
              timeValue: DateTime.utc(2025, 7),
              timePeriodType: TimePeriodType.week,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
          syncedGoals: [
            GoalDto(
              id: newGoalId,
              name: 'goal',
              description: 'desc',
              timePeriodId: newTimePeriodId,
              isCompleted: false,
              started: DateTime.utc(2025, 6, 15),
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        final result = await h.runSync();
        expect(result, isA<Success<void>>());

        final tpRow = await (h.database.select(
          h.database.timePeriodsTable,
        )..where((t) => t.id.equals(newTimePeriodId))).getSingleOrNull();
        final goalRow = await (h.database.select(
          h.database.goalsTable,
        )..where((t) => t.id.equals(newGoalId))).getSingleOrNull();

        expect(tpRow, isNotNull);
        expect(goalRow, isNotNull);
        expect(
          goalRow!.timePeriodId,
          newTimePeriodId,
          reason: 'Goal should reference the newly upserted time period',
        );
      },
    );

    test(
      'Bonus: HabitUnit and HabitInterval arrive together with deferred FKs',
      () async {
        // HabitInterval references HabitUnit twice (habitUnitId, goalUnitId).
        // Immediate FK checks would fail since both arrive in one batch.
        const newUnitId = 'new-unit';
        const newIntervalId = 'new-interval';

        final response = h.buildEmptyResponse().copyWith(
          syncedHabitUnits: [
            HabitUnitDto(
              id: newUnitId,
              name: 'km',
              unitType: UnitType.length,
              isGlobal: false,
              isArchived: false,
              isTemplate: false,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
          syncedHabitIntervals: [
            HabitIntervalDto(
              id: newIntervalId,
              goalIntervalType: GoalIntervalType.perDay,
              showHabitIntervalType: ShowHabitIntervalType.daily,
              showHabitOnDays: '1,2,3,4,5,6,7',
              startDate: DateTime.utc(2025, 6, 15),
              completionGoal: 1,
              isGlobal: false,
              habitUnitId: newUnitId,
              goalUnitId: newUnitId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        final result = await h.runSync();
        expect(result, isA<Success<void>>());

        final unitRow = await (h.database.select(
          h.database.habitUnitsTable,
        )..where((t) => t.id.equals(newUnitId))).getSingleOrNull();
        final intervalRow = await (h.database.select(
          h.database.habitIntervalsTable,
        )..where((t) => t.id.equals(newIntervalId))).getSingleOrNull();

        expect(unitRow, isNotNull);
        expect(intervalRow, isNotNull);
        expect(intervalRow!.habitUnitId, newUnitId);
        expect(intervalRow.goalUnitId, newUnitId);
      },
    );
  });
}
