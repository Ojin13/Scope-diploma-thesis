import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/pending_post_reset_sync_holder.dart';

import '../../helpers/test_helpers.dart';
import 'helpers/auth_cleanup_integration_test_harness.dart';

void main() {
  late AuthCleanupIntegrationTestHarness h;

  setUpAll(initTestEnvironment);

  setUp(() async {
    h = AuthCleanupIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('ApplyRemoteAccountDeletionUseCase full-wipe contract', () {
    test(
      'signs out of Firebase (best-effort), wipes all local state - '
      'no backend call',
      () async {
        await h.seedPopulatedUser();

        final result = await h.applyRemoteAccountDeletionUseCase(NoParams());

        expect(result, isA<Success<void>>());
        // Server already deleted the user, must not call backend again.
        verifyNever(() => h.mockRemote.deleteCurrentUserAccount());
        // Uses firebaseSignOut because the initiating device may have
        // already deleted the Firebase account.
        h.assertFirebaseSignedOut();
        verifyNever(() => h.mockAuth.deleteAccount());
        await h.assertNoUserResidue();
        await h.assertUserRowDeleted();
        await h.assertDriftCatalogTablesSeeded();
      },
    );

    test('deletes encryption and HMAC keys, preserves DB passphrase', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteAccountDeletionUseCase(NoParams());

      h.assertSecureStorage(
        encryptionKeyPresent: false,
        hmacKeyPresent: false,
        databasePassphrasePresent: true,
      );
    });

    test('clears onboarding flag', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteAccountDeletionUseCase(NoParams());

      h.assertSettings(onboardingCompleted: false);
      expect(h.settingsRepo.resetOnboardingCompletionCallCount, 1);
    });

    test(
      'logs remoteAccountDeletionDetected analytics event (distinct from '
      'self-initiated deletion)',
      () async {
        await h.seedPopulatedUser();

        await h.applyRemoteAccountDeletionUseCase(NoParams());

        h
          ..assertAnalyticsEventLogged(
            const AnalyticsEvent.remoteAccountDeletionDetected(),
          )
          ..assertAnalyticsUserPropertiesCleared();
      },
    );

    test('cancels all pending notifications', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteAccountDeletionUseCase(NoParams());

      h.assertNotificationsCancelled();
    });

    test('clears PendingPostResetSyncHolder flag', () async {
      await h.seedPopulatedUser();
      PendingPostResetSyncHolder().markPending(snackbarMessage: 'test');

      await h.applyRemoteAccountDeletionUseCase(NoParams());

      expect(PendingPostResetSyncHolder().isPending, isFalse);
    });
  });

  group('ApplyRemoteAccountDeletionUseCase Firebase tolerance', () {
    test(
      'still wipes local state when Firebase sign-out fails '
      '(account may already be gone server-side)',
      () async {
        // Cached token may be invalid since the initiating device deleted
        // the Firebase account. Local wipe must still run.
        await h.seedPopulatedUser();
        when(() => h.mockAuth.firebaseSignOut()).thenAnswer(
          (_) async => const Failure<void>('user-not-found'),
        );

        final result = await h.applyRemoteAccountDeletionUseCase(NoParams());

        expect(result, isA<Success<void>>());
        await h.assertUserRowDeleted();
        h
          ..assertSecureStorage(
            encryptionKeyPresent: false,
            hmacKeyPresent: false,
          )
          ..assertSettings(onboardingCompleted: false);
      },
    );
  });
}
