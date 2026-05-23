import 'package:drift/drift.dart' hide isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/data/remote/dto/inventory/inventory_entry_dto.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/scope_core.dart';

import 'helpers/sync_integration_test_harness.dart';

// Covers the skip-stale guard in LocalDbDataSource.upsertFromRemote. The
// guard stops server responses from clobbering local rows that have
// unsynced changes newer than the server's view (e.g. the inventory
// duplication bug where an equipped item's soft-deleted inventory row
// was being resurrected by a stale sync response).
void main() {
  late SyncIntegrationTestHarness h;

  setUp(() async {
    h = SyncIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('upsertFromRemote skip-stale guard', () {
    test(
      'Regression: stale server inventory entry does NOT resurrect a '
      'locally soft-deleted row (equipment duplication bug)',
      () async {
        // Inventory entry soft-deleted locally with needsSync=true.
        const entryId = 'inv-entry-1';
        final localDeletedAt = DateTime.utc(2025, 6, 20);
        await h.database
            .into(h.database.inventoryEntriesTable)
            .insert(
              InventoryEntriesTableCompanion.insert(
                id: entryId,
                itemId: SyncIntegrationTestHarness.kSeedItemInstanceId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 15)),
                updatedAtUtc: localDeletedAt,
                needsSync: const Value(true),
                isDeleted: const Value(true),
              ),
            );

        // Server echoes a stale version (isDeleted=false) from before the
        // local delete arrived.
        final response = h.buildEmptyResponse().copyWith(
          syncedInventoryEntries: [
            InventoryEntryDto(
              id: entryId,
              itemId: SyncIntegrationTestHarness.kSeedItemInstanceId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 18), // older than local
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        final row = await (h.database.select(
          h.database.inventoryEntriesTable,
        )..where((t) => t.id.equals(entryId))).getSingleOrNull();

        expect(row, isNotNull);
        expect(
          row!.isDeleted,
          isTrue,
          reason:
              'Local tombstone must survive - stale server response must '
              'NOT resurrect a row the client just deleted',
        );
        expect(
          row.needsSync,
          isTrue,
          reason:
              'Pending flag must stay true so the delete gets re-uploaded '
              'on the next sync cycle',
        );
        expect(
          row.updatedAtUtc,
          localDeletedAt,
          reason: 'Local updatedAt must not be overwritten by server value',
        );
      },
    );

    test(
      'Multi-device LWW still works: server row with NEWER updatedAt '
      'overrides local needsSync=true row (another device edited later)',
      () async {
        // Local pending at T=15, server has a newer edit at T=20. LWW
        // says the later server wins.
        await h.database
            .into(h.database.tasksTable)
            .insert(
              TasksTableCompanion.insert(
                id: 'task-multi-device',
                name: 'Local Alice',
                description: 'desc',
                timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 10)),
                updatedAtUtc: DateTime.utc(2025, 6, 15),
                needsSync: const Value(true),
                isDeleted: const Value(false),
              ),
            );

        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'task-multi-device',
              name: 'Remote Bob (newer)',
              description: 'desc',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 10),
              updatedAt: DateTime.utc(2025, 6, 20), // newer than local
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        final row = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('task-multi-device'))).getSingleOrNull();

        expect(row!.name, 'Remote Bob (newer)');
        expect(
          row.needsSync,
          isFalse,
          reason: 'Server was newer - upsert proceeded and cleared the flag',
        );
      },
    );

    test(
      "Round-trip echo converges: server echoes back the client's own "
      'upload (equal updatedAt) and needsSync is cleared',
      () async {
        // Local pending at T=15. Server preserves client timestamp on
        // download. Skip-guard uses strict isAfter, equal timestamps do
        // not skip.
        final sharedTimestamp = DateTime.utc(2025, 6, 15);
        await h.database
            .into(h.database.tasksTable)
            .insert(
              TasksTableCompanion.insert(
                id: 'task-echo',
                name: 'Alice',
                description: 'desc',
                timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 10)),
                updatedAtUtc: sharedTimestamp,
                needsSync: const Value(true),
                isDeleted: const Value(false),
              ),
            );

        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'task-echo',
              name: 'Alice',
              description: 'desc',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 10),
              updatedAt: sharedTimestamp, // same as local
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        final row = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('task-echo'))).getSingleOrNull();

        expect(
          row!.needsSync,
          isFalse,
          reason:
              'Equal timestamps must NOT skip - strict isAfter check lets '
              'the round-trip echo converge and clear the pending flag',
        );
      },
    );

    test(
      'No local row: insert proceeds normally (guard is inert for '
      'brand-new server rows)',
      () async {
        const newId = 'inv-brand-new';
        final response = h.buildEmptyResponse().copyWith(
          syncedInventoryEntries: [
            InventoryEntryDto(
              id: newId,
              itemId: SyncIntegrationTestHarness.kSeedItemInstanceId,
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        final row = await (h.database.select(
          h.database.inventoryEntriesTable,
        )..where((t) => t.id.equals(newId))).getSingleOrNull();

        expect(row, isNotNull);
        expect(row!.isDeleted, isFalse);
      },
    );

    test(
      'Local row with needsSync=false: server always wins, regardless of '
      'timestamp order (guard only protects unsynced local changes)',
      () async {
        // Local row is synced (needsSync=false) but newer than server.
        // Guard must not skip, no local intent to protect.
        await h.database
            .into(h.database.tasksTable)
            .insert(
              TasksTableCompanion.insert(
                id: 'task-synced-newer',
                name: 'Local',
                description: 'desc',
                timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
                userId: SyncIntegrationTestHarness.kTestUserId,
                createdAt: Value(DateTime.utc(2025, 6, 10)),
                updatedAtUtc: DateTime.utc(2025, 6, 25),
                needsSync: const Value(false),
                isDeleted: const Value(false),
              ),
            );

        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'task-synced-newer',
              name: 'Remote',
              description: 'desc',
              isCompleted: false,
              timePeriodId: SyncIntegrationTestHarness.kSeedTimePeriodId,
              createdAt: DateTime.utc(2025, 6, 10),
              updatedAt: DateTime.utc(2025, 6, 20), // older than local
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        await h.runSync();

        final row = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('task-synced-newer'))).getSingleOrNull();

        expect(
          row!.name,
          'Remote',
          reason:
              'needsSync=false means no pending local intent - server '
              'wins unconditionally',
        );
      },
    );
  });
}
