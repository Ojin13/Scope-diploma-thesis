import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/pending_post_reset_sync_holder.dart';

import '../../helpers/test_helpers.dart';
import 'helpers/auth_cleanup_integration_test_harness.dart';

// Pins the best-effort contract of SessionCleanupService: every cleanup
// step runs to completion regardless of prior failures.
void main() {
  late AuthCleanupIntegrationTestHarness h;

  setUpAll(initTestEnvironment);

  setUp(() async {
    h = AuthCleanupIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('clearUserState resilience to step failures', () {
    test(
      'notification-cancel exception: wipe still completes, later steps ran',
      () async {
        await h.seedPopulatedUser();
        when(
          () => h.mockNotifications.cancelAllNotifications(),
        ).thenThrow(Exception('simulated notification plugin failure'));

        // best-effort helper swallows and logs.
        await h.sessionCleanupService.clearUserState();

        await h.assertUserRowDeleted();
        h.assertSecureStorage(
          encryptionKeyPresent: false,
          hmacKeyPresent: false,
        );
        expect(
          h.settingsRepo.resetSyncAndNotificationSettingsCallCount,
          1,
          reason: 'settings reset must run even after notification throw',
        );
        h.assertAnalyticsResetDataCalled();
      },
    );

    test(
      'deleteEncryptionKey Failure result: key would be cleared normally, '
      'later steps continue; Failure is observable via Crashlytics',
      () async {
        await h.seedPopulatedUser();
        h.secureStorage.failDeleteEncryptionKey = true;

        await h.sessionCleanupService.clearUserState();

        // Fake returns Failure without mutating, key stays.
        expect(h.secureStorage.encryptionKey, isNotNull);

        expect(h.secureStorage.hmacKey, isNull);
        expect(h.settingsRepo.resetSyncAndNotificationSettingsCallCount, 1);
        h.assertAnalyticsResetDataCalled();
        expect(PendingPostResetSyncHolder().isPending, isFalse);
      },
    );

    test(
      'deleteEncryptionKey exception: subsequent steps still run',
      () async {
        await h.seedPopulatedUser();
        h.secureStorage.throwOnDeleteEncryptionKey = true;

        await h.sessionCleanupService.clearUserState();

        expect(h.secureStorage.hmacKey, isNull);
        expect(h.settingsRepo.resetSyncAndNotificationSettingsCallCount, 1);
        h.assertAnalyticsResetDataCalled();
      },
    );

    test(
      'deleteHmacKey Failure: later steps continue',
      () async {
        await h.seedPopulatedUser();
        h.secureStorage.failDeleteHmacKey = true;

        await h.sessionCleanupService.clearUserState();

        expect(h.secureStorage.hmacKey, isNotNull);
        expect(h.settingsRepo.resetSyncAndNotificationSettingsCallCount, 1);
        h.assertAnalyticsResetDataCalled();
      },
    );

    test(
      'settings-reset Failure: analytics + holder still clear',
      () async {
        await h.seedPopulatedUser();
        h.settingsRepo.failResetSyncAndNotificationSettings = true;
        PendingPostResetSyncHolder().markPending(snackbarMessage: 'prior');

        await h.sessionCleanupService.clearUserState();

        expect(h.settingsRepo.habitReminderEnabled, isTrue);
        h.assertAnalyticsResetDataCalled();
        expect(PendingPostResetSyncHolder().isPending, isFalse);
      },
    );

    test(
      'analytics exception: PendingPostResetSyncHolder still cleared',
      () async {
        // Best-effort wrapper swallows the throw so the holder clear at the
        // end still runs.
        await h.seedPopulatedUser();
        PendingPostResetSyncHolder().markPending(snackbarMessage: 'prior');
        when(
          () => h.mockAnalytics.clearOnboardingUserProperties(),
        ).thenThrow(Exception('simulated analytics plugin failure'));

        await h.sessionCleanupService.clearUserState();

        expect(
          PendingPostResetSyncHolder().isPending,
          isFalse,
          reason: 'holder must clear even when a prior analytics step threw',
        );
      },
    );

    test(
      'resetData exception: holder still cleared',
      () async {
        await h.seedPopulatedUser();
        PendingPostResetSyncHolder().markPending(snackbarMessage: 'prior');
        when(
          () => h.mockAnalytics.resetData(),
        ).thenThrow(Exception('simulated analytics reset failure'));

        await h.sessionCleanupService.clearUserState();

        expect(PendingPostResetSyncHolder().isPending, isFalse);
      },
    );

    test(
      'multiple failures: every step still attempts to run',
      () async {
        // Worst case: everything fails. Wipe must complete without throwing
        // and the final holder clear must run.
        await h.seedPopulatedUser();
        PendingPostResetSyncHolder().markPending(snackbarMessage: 'prior');
        when(
          () => h.mockNotifications.cancelAllNotifications(),
        ).thenThrow(Exception('notif'));
        when(() => h.mockImageCache.clearAll()).thenThrow(Exception('img'));
        h.secureStorage.failDeleteEncryptionKey = true;
        h.secureStorage.failDeleteHmacKey = true;
        h.settingsRepo.failResetSyncAndNotificationSettings = true;
        when(
          () => h.mockAnalytics.clearOnboardingUserProperties(),
        ).thenThrow(Exception('analytics prop'));
        when(
          () => h.mockAnalytics.resetData(),
        ).thenThrow(Exception('analytics reset'));

        await h.sessionCleanupService.clearUserState();

        await h.assertUserRowDeleted();
        expect(PendingPostResetSyncHolder().isPending, isFalse);
      },
    );
  });

  group('clearUserStateForAccountReset resilience', () {
    test(
      'notification-cancel exception: reset wipe still completes',
      () async {
        await h.seedPopulatedUser();
        when(
          () => h.mockNotifications.cancelAllNotifications(),
        ).thenThrow(Exception('simulated notification plugin failure'));

        final result = await h.sessionCleanupService
            .clearUserStateForAccountReset();

        expect(result, isA<Success<void>>());
        await h.assertUserRowPreservedWithProgressionZeroed();
      },
    );

    test(
      'image-cache-clear exception: reset wipe still completes',
      () async {
        await h.seedPopulatedUser();
        when(
          () => h.mockImageCache.clearAll(),
        ).thenThrow(Exception('simulated cache failure'));

        final result = await h.sessionCleanupService
            .clearUserStateForAccountReset();

        expect(result, isA<Success<void>>());
        await h.assertUserRowPreservedWithProgressionZeroed();
      },
    );

    test(
      'settings-reset Failure is returned via Result (by design)',
      () async {
        await h.seedPopulatedUser();
        h.settingsRepo.failResetSyncAndNotificationSettings = true;

        final result = await h.sessionCleanupService
            .clearUserStateForAccountReset();

        // Callers see the Failure and log it as non-fatal, DB reset was OK.
        expect(result, isA<Failure<void>>());
        await h.assertNoUserResidue(userRowPreserved: true);
      },
    );
  });
}
