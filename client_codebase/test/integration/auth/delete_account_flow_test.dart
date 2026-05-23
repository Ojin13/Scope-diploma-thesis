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

  group('DeleteAccountUseCase full-wipe contract', () {
    test(
      'calls backend delete, deletes Firebase account, wipes local state',
      () async {
        await h.seedPopulatedUser();

        final result = await h.deleteAccountUseCase(NoParams());

        expect(result, isA<Success<void>>());
        verify(() => h.mockRemote.deleteCurrentUserAccount()).called(1);
        h.assertFirebaseAccountDeleted();
        await h.assertNoUserResidue();
        await h.assertUserRowDeleted();
        await h.assertDriftCatalogTablesSeeded();
      },
    );

    test('deletes encryption and HMAC keys, preserves DB passphrase', () async {
      await h.seedPopulatedUser();

      await h.deleteAccountUseCase(NoParams());

      h.assertSecureStorage(
        encryptionKeyPresent: false,
        hmacKeyPresent: false,
        databasePassphrasePresent: true,
      );
    });

    test('clears onboarding flag (new user starts fresh)', () async {
      await h.seedPopulatedUser();

      await h.deleteAccountUseCase(NoParams());

      // hasCompletedOnboarding clears, the key difference from sign-out.
      h.assertSettings(onboardingCompleted: false);
      expect(
        h.settingsRepo.resetOnboardingCompletionCallCount,
        1,
        reason: 'resetOnboardingCompletion must be called exactly once',
      );
    });

    test(
      'logs accountDeleted analytics event + clears user properties',
      () async {
        await h.seedPopulatedUser();

        await h.deleteAccountUseCase(NoParams());

        h
          ..assertAnalyticsEventLogged(const AnalyticsEvent.accountDeleted())
          ..assertAnalyticsUserPropertiesCleared();
      },
    );

    test('cancels all pending notifications', () async {
      await h.seedPopulatedUser();

      await h.deleteAccountUseCase(NoParams());

      h.assertNotificationsCancelled();
    });

    test('clears PendingPostResetSyncHolder flag', () async {
      await h.seedPopulatedUser();
      PendingPostResetSyncHolder().markPending(snackbarMessage: 'test');

      await h.deleteAccountUseCase(NoParams());

      expect(PendingPostResetSyncHolder().isPending, isFalse);
    });
  });

  group('DeleteAccountUseCase re-auth branches', () {
    test(
      'aborts before backend call when Apple token revocation fails',
      () async {
        await h.seedPopulatedUser();
        when(() => h.mockAuth.revokeAppleTokenIfNeeded()).thenAnswer(
          (_) async => const Failure<void>('Apple revocation cancelled'),
        );

        final result = await h.deleteAccountUseCase(NoParams());

        expect(result, isA<Failure<void>>());
        verifyNever(() => h.mockRemote.deleteCurrentUserAccount());
        verifyNever(() => h.mockAuth.deleteAccount());
        h.assertSecureStorage(
          encryptionKeyPresent: true,
          hmacKeyPresent: true,
        );
        final users = await h.database.select(h.database.usersTable).get();
        expect(users, hasLength(1), reason: 'user row should still exist');
      },
    );

    test('aborts before backend call when Google re-auth fails', () async {
      await h.seedPopulatedUser();
      when(() => h.mockAuth.reauthenticateWithGoogleIfNeeded()).thenAnswer(
        (_) async => const Failure<void>('Google re-auth cancelled'),
      );

      final result = await h.deleteAccountUseCase(NoParams());

      expect(result, isA<Failure<void>>());
      verifyNever(() => h.mockRemote.deleteCurrentUserAccount());
      h.assertSecureStorage(
        encryptionKeyPresent: true,
        hmacKeyPresent: true,
      );
    });
  });

  group('DeleteAccountUseCase backend failure', () {
    test(
      'aborts before Firebase delete and local wipe when backend fails',
      () async {
        await h.seedPopulatedUser();
        when(() => h.mockRemote.deleteCurrentUserAccount()).thenAnswer(
          (_) async => const Failure<void>('Backend unreachable'),
        );

        final result = await h.deleteAccountUseCase(NoParams());

        expect(result, isA<Failure<void>>());
        verifyNever(() => h.mockAuth.deleteAccount());
        h.assertSecureStorage(
          encryptionKeyPresent: true,
          hmacKeyPresent: true,
        );
        final users = await h.database.select(h.database.usersTable).get();
        expect(users, hasLength(1));
      },
    );
  });

  group('DeleteAccountUseCase exception handling', () {
    test(
      'returns Failure when backend deleteCurrentUserAccount throws an '
      'exception (not just returns Failure)',
      () async {
        await h.seedPopulatedUser();
        when(
          () => h.mockRemote.deleteCurrentUserAccount(),
        ).thenThrow(Exception('Network timeout'));

        final result = await h.deleteAccountUseCase(NoParams());

        expect(result, isA<Failure<void>>());
        // Backend exception aborted before reaching local wipe.
        verifyNever(() => h.mockAuth.deleteAccount());
        h.assertSecureStorage(
          encryptionKeyPresent: true,
          hmacKeyPresent: true,
        );
      },
    );
  });

  group('DeleteAccountUseCase Firebase failure tolerance', () {
    test(
      'still wipes local state when Firebase delete fails '
      '(backend data is already gone)',
      () async {
        await h.seedPopulatedUser();
        when(() => h.mockAuth.deleteAccount()).thenAnswer(
          (_) async => const Failure<void>('requires-recent-login'),
        );

        final result = await h.deleteAccountUseCase(NoParams());

        // Backend is already deleted, local wipe must still run.
        expect(result, isA<Success<void>>());
        await h.assertUserRowDeleted();
        h.assertSecureStorage(
          encryptionKeyPresent: false,
          hmacKeyPresent: false,
        );
      },
    );
  });
}
