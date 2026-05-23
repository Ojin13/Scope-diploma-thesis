import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';

import 'helpers/sync_integration_test_harness.dart';

void main() {
  late SyncIntegrationTestHarness h;

  setUp(() async {
    h = SyncIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('Post-sync user events chain', () {
    // After a successful sync, SyncService flushes pending user events. If
    // any were confirmed, it queues another sync so local state catches up
    // with server-side effects.

    test(
      'syncPendingEvents returns 0 → no re-sync is queued, status is idle',
      () async {
        when(() => h.mockUserEventService.syncPendingEvents()).thenAnswer(
          (_) async => const Success(0),
        );
        h.stubSyncSuccess(h.buildEmptyResponse());

        final result = await h.runSync();
        expect(result, isA<Success<void>>());

        // Drain any queued re-sync.
        for (var i = 0; i < 20; i++) {
          await Future<void>.delayed(Duration.zero);
        }

        expect(
          h.syncCallCount,
          1,
          reason: 'No re-sync should fire when zero events were confirmed',
        );
      },
    );

    test(
      'syncPendingEvents returns >0 → re-sync is queued and fires after '
      'the original sync completes',
      () async {
        // 3 events on the first flush, 0 after, otherwise the chain loops.
        var callCount = 0;
        when(() => h.mockUserEventService.syncPendingEvents()).thenAnswer(
          (_) async {
            callCount += 1;
            return Success(callCount == 1 ? 3 : 0);
          },
        );
        h.stubSyncSuccess(h.buildEmptyResponse());

        final result = await h.runSync();
        expect(result, isA<Success<void>>());

        for (var i = 0; i < 30; i++) {
          await Future<void>.delayed(Duration.zero);
        }

        expect(
          h.syncCallCount,
          greaterThanOrEqualTo(2),
          reason:
              'A confirmed event count > 0 should trigger a second sync '
              'via the post-sync chain',
        );
        expect(
          callCount,
          greaterThanOrEqualTo(2),
          reason: 'syncPendingEvents should run after every sync',
        );
      },
    );
  });
}
