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

  group('DeleteAnonymousAccountUseCase full-wipe contract', () {
    test('wipes local state and deletes Firebase anonymous account', () async {
      await h.seedPopulatedUser();

      final result = await h.deleteAnonymousAccountUseCase(NoParams());

      expect(result, isA<Success<void>>());
      verifyNever(() => h.mockRemote.deleteCurrentUserAccount());
      h.assertFirebaseAccountDeleted();
      await h.assertNoUserResidue();
      await h.assertUserRowDeleted();
      await h.assertDriftCatalogTablesSeeded();
    });

    test('deletes encryption and HMAC keys, preserves DB passphrase', () async {
      await h.seedPopulatedUser();

      await h.deleteAnonymousAccountUseCase(NoParams());

      h.assertSecureStorage(
        encryptionKeyPresent: false,
        hmacKeyPresent: false,
        databasePassphrasePresent: true,
      );
    });

    test('clears onboarding flag', () async {
      await h.seedPopulatedUser();

      await h.deleteAnonymousAccountUseCase(NoParams());

      h.assertSettings(onboardingCompleted: false);
      expect(h.settingsRepo.resetOnboardingCompletionCallCount, 1);
    });

    test(
      'logs accountDeleted analytics event + clears user properties',
      () async {
        await h.seedPopulatedUser();

        await h.deleteAnonymousAccountUseCase(NoParams());

        h
          ..assertAnalyticsEventLogged(const AnalyticsEvent.accountDeleted())
          ..assertAnalyticsUserPropertiesCleared();
      },
    );

    test('cancels all pending notifications', () async {
      await h.seedPopulatedUser();

      await h.deleteAnonymousAccountUseCase(NoParams());

      h.assertNotificationsCancelled();
    });

    test('clears PendingPostResetSyncHolder flag', () async {
      await h.seedPopulatedUser();
      PendingPostResetSyncHolder().markPending(snackbarMessage: 'test');

      await h.deleteAnonymousAccountUseCase(NoParams());

      expect(PendingPostResetSyncHolder().isPending, isFalse);
    });
  });

  group('DeleteAnonymousAccountUseCase Firebase-delete tolerance', () {
    test(
      'returns Success and wipes local state even when Firebase delete fails',
      () async {
        // Anonymous Firebase deletes can fail. Local wipe must still run.
        await h.seedPopulatedUser();
        when(() => h.mockAuth.deleteAccount()).thenAnswer(
          (_) async => const Failure<void>('Firebase delete failed'),
        );

        final result = await h.deleteAnonymousAccountUseCase(NoParams());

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
