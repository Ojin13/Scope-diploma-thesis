// Drift is a transitive dependency via scope_core; the direct import is
// intentional so tests can build typed Companion inserts.
// ignore: depend_on_referenced_packages
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/scope_core.dart';

import 'helpers/sync_integration_test_harness.dart';

// Regression guards for two sync invariants:
// 1. Crash-window atomicity: a failed download upsert must not advance any
//    post-upsert state. lastSyncTime stays put, dirty rows stay dirty, and
//    no partial response rows leak in.
// 2. Server-echo contract: needsSync only clears when the server echoes the
//    uploaded row back. A missing echo means the row stays dirty and gets
//    retried on the next sync.
void main() {
  late SyncIntegrationTestHarness h;

  setUp(() async {
    h = SyncIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('Sync transaction atomicity', () {
    test(
      'Upsert failure mid-transaction → lastSyncTime unchanged, dirty '
      'uploaded rows still needsSync=true, no partial response rows '
      'persisted',
      () async {
        // Arrange
        const dirtyTaskId = 'locally-dirty-task';
        await h.database
            .into(h.database.tasksTable)
            .insert(
              TasksTableCompanion.insert(
                id: dirtyTaskId,
                name: 'local edit',
                description: 'local edit',
                timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 15)),
                updatedAtUtc: DateTime.utc(2025, 6, 15),
                needsSync: const Value(true),
                isDeleted: const Value(false),
              ),
            );

        final lastSyncTimeBefore = await h.getLastSyncTime();

        // Response has one valid task and one orphan task with a missing
        // timePeriodId. With deferred FKs, the orphan blows up the whole
        // transaction so the valid row must roll back too.
        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'echo-me',
              name: 'clean',
              description: 'clean',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
            TaskDto(
              id: 'orphan-task',
              name: 'orphan',
              description: 'orphan',
              isCompleted: false,
              timePeriodId: 'nonexistent-time-period',
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        // Act
        final result = await h.runSync();

        // Assert
        expect(
          result,
          isA<Failure<void>>(),
          reason:
              'Sync must surface the FK-violation failure. If this starts '
              'returning Success, the upsert transaction has silently '
              'swallowed an error.',
        );

        final lastSyncTimeAfter = await h.getLastSyncTime();
        expect(
          lastSyncTimeAfter,
          lastSyncTimeBefore,
          reason:
              'lastSyncTime must not advance when the upsert rolls back. '
              'Otherwise setLastSyncTime is being called before commit, '
              'a split-brain bug.',
        );

        final dirtyRow = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals(dirtyTaskId))).getSingleOrNull();
        expect(dirtyRow, isNotNull);
        expect(
          dirtyRow!.needsSync,
          isTrue,
          reason:
              'Uploaded dirty row must remain dirty when the sync fails, '
              'otherwise the change is silently lost.',
        );

        final cleanRow = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('echo-me'))).getSingleOrNull();
        expect(
          cleanRow,
          isNull,
          reason:
              'Valid response row must not survive a failed batch, the '
              'whole Drift transaction rolls back as one unit.',
        );

        final orphanRow = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('orphan-task'))).getSingleOrNull();
        expect(orphanRow, isNull);
      },
    );
  });

  group('Server-echo confirmation contract', () {
    test(
      'Server omits uploaded row from response → needsSync stays true so '
      'the row will be re-uploaded next sync',
      () async {
        // Arrange
        const uploadedTaskId = 'uploaded-but-not-echoed';
        await h.database
            .into(h.database.tasksTable)
            .insert(
              TasksTableCompanion.insert(
                id: uploadedTaskId,
                name: 'pending',
                description: 'pending',
                timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 15)),
                updatedAtUtc: DateTime.utc(2025, 6, 15),
                needsSync: const Value(true),
                isDeleted: const Value(false),
              ),
            );

        // Empty response simulates the server accepting the write but not
        // echoing it back. The client must not treat that as confirmation.
        h.stubSyncSuccess(h.buildEmptyResponse());

        // Act
        final result = await h.runSync();

        // Assert
        expect(result, isA<Success<void>>());

        final row = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals(uploadedTaskId))).getSingleOrNull();
        expect(row, isNotNull);
        expect(
          row!.needsSync,
          isTrue,
          reason:
              'needsSync must only clear on an explicit server echo. Empty '
              'response leaves the row dirty so it retries next sync.',
        );

        // Sanity check that the upload actually happened.
        final lastRequest = h.lastSyncRequest;
        expect(lastRequest, isNotNull);
        expect(
          lastRequest!.tasksForSync.any((t) => t.id == uploadedTaskId),
          isTrue,
          reason: 'Sanity check: dirty row should be in the upload batch.',
        );
      },
    );
  });
}
