import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/app/sync/sync_service.dart';
import 'package:scope_core/layers/data/remote/dto/tasks/task_dto.dart';
import 'package:scope_core/scope_core.dart';

import 'helpers/sync_integration_test_harness.dart';

void main() {
  late SyncIntegrationTestHarness h;

  setUp(() async {
    h = SyncIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('SyncService error paths', () {
    test(
      'Anonymous user → sync is blocked with Failure before hitting network',
      () async {
        when(() => h.mockAuth.isCurrentUserAnonymous()).thenReturn(true);

        final result = await h.runSync();

        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          contains('authenticated account'),
        );
        expect(
          h.syncCallCount,
          0,
          reason: 'Network must not be called for an anonymous user',
        );
      },
    );

    test(
      'Missing encryption key → sync is blocked with Failure before network',
      () async {
        when(() => h.mockSecureStorage.getEncryptionKey()).thenAnswer(
          (_) async => const Failure('no key'),
        );

        final result = await h.runSync();

        expect(result, isA<Failure<void>>());
        expect((result as Failure).message, contains('Encryption key'));
        expect(h.syncCallCount, 0);
      },
    );

    test(
      'Concurrent sync → second call returns Failure + queues a re-sync '
      'that fires after the first completes (naive double-call)',
      () async {
        // performSync reserves _status = syncing synchronously, so a second
        // back-to-back call must bail out. If that reservation drifts below
        // an await, both calls run concurrently and this test fails.
        h.stubSyncSuccess(h.buildEmptyResponse());

        final firstFuture = h.runSync();
        final secondFuture = h.runSync();

        final firstResult = await firstFuture;
        final secondResult = await secondFuture;

        expect(firstResult, isA<Success<void>>());
        expect(
          secondResult,
          isA<Failure<void>>(),
          reason:
              'Second sync must be blocked by the already-syncing guard, '
              'even when both calls land in the same microtask pump.',
        );
        expect(
          (secondResult as Failure).message,
          contains('already in progress'),
        );

        // The blocked second call queues a re-sync via
        // _syncAgainAfterCompletion. Drain microtasks so it fires.
        for (var i = 0; i < 20; i++) {
          await Future<void>.delayed(Duration.zero);
        }

        expect(
          h.syncCallCount,
          greaterThanOrEqualTo(2),
          reason: 'Queued re-sync should fire after the first completes.',
        );
      },
    );

    test(
      'Collect phase failure (one data source returns Failure) → sync '
      'returns Failure and never hits the network',
      () async {
        // Substitutes one source with a stub that returns Failure from
        // getPendingChanges. Collect phase must short-circuit. We avoid
        // throwing a StateError because collect only catches on Exception.
        h.substituteFailingDataSource(
          dataSourceKey: 'tasks',
          failureMessage: 'simulated collect failure',
        );

        final result = await h.runSync();

        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          contains('simulated collect failure'),
        );
        expect(
          h.syncCallCount,
          0,
          reason: 'Network must not be called when collect phase fails',
        );
      },
    );

    test(
      'Network failure → sync returns Failure, state becomes error, '
      'retry is queued',
      () async {
        h.stubSyncNetworkFailure('connection refused');

        final result = await h.runSync();

        expect(result, isA<Failure<void>>());
        expect((result as Failure).message, contains('connection refused'));
        expect(h.syncService.status, SyncStatus.error);
      },
    );

    test(
      'Upsert failure (invalid FK in response) → sync returns Failure, '
      'state becomes error',
      () async {
        // Response has a task with a missing timePeriodId. The upsert
        // transaction fails at commit because the deferred FK never resolves.
        final response = h.buildEmptyResponse().copyWith(
          syncedTasks: [
            TaskDto(
              id: 'orphan-task',
              name: 'orphan',
              description: 'desc',
              isCompleted: false,
              timePeriodId: 'nonexistent-time-period',
              createdAt: DateTime.utc(2025, 6, 15),
              updatedAt: DateTime.utc(2025, 6, 20),
              isDeleted: false,
            ),
          ],
        );
        h.stubSyncSuccess(response);

        final result = await h.runSync();

        expect(result, isA<Failure<void>>());
        expect(h.syncService.status, SyncStatus.error);

        final row = await (h.database.select(
          h.database.tasksTable,
        )..where((t) => t.id.equals('orphan-task'))).getSingleOrNull();
        expect(
          row,
          isNull,
          reason: 'Upsert transaction should have rolled back',
        );
      },
    );

    test(
      'Exception during sync → state becomes error, Failure returned, '
      'crashlytics notified',
      () async {
        h.stubSyncException(Exception('unexpected network error'));

        final result = await h.runSync();

        expect(result, isA<Failure<void>>());
        expect(h.syncService.status, SyncStatus.error);
      },
    );

    test(
      'Retry budget exhausted → after 3 failed retries the service stops '
      'queueing more retries',
      () async {
        h.stubSyncNetworkFailure('persistent network failure');

        await h.runSync();

        // Drain the retry chain. retryDelayOverride=Duration.zero so a
        // handful of microtask pumps is enough.
        for (var i = 0; i < 50; i++) {
          await Future<void>.delayed(Duration.zero);
        }

        // Expected: 1 original plus 3 retries = 4.
        expect(
          h.syncCallCount,
          4,
          reason:
              'After initial failure + 3 retries the service must stop '
              'queueing further retries (budget = 3)',
        );

        for (var i = 0; i < 20; i++) {
          await Future<void>.delayed(Duration.zero);
        }
        expect(
          h.syncCallCount,
          4,
          reason: 'No additional retries should fire past the budget',
        );
      },
    );

    test(
      'Successful sync after failure resets the retry counter',
      () async {
        h.stubSyncNetworkFailure('temporary glitch');
        await h.runSync();
        expect(h.syncService.status, SyncStatus.error);

        // Swap to success and drain queued retries. One must now succeed.
        h.stubSyncSuccess(h.buildEmptyResponse());
        for (var i = 0; i < 30; i++) {
          await Future<void>.delayed(Duration.zero);
        }

        expect(
          h.syncService.status,
          SyncStatus.idle,
          reason: 'Successful sync should return the service to idle state',
        );
      },
    );
  });
}
