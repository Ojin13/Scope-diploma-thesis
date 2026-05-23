import 'package:flutter/material.dart' show ThemeMode;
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

  group('SignOutUseCase full-wipe contract', () {
    test('wipes user-owned rows and deletes user row', () async {
      await h.seedPopulatedUser();

      final result = await h.signOutUseCase(NoParams());

      expect(result, isA<Success<void>>());
      await h.assertNoUserResidue();
      await h.assertUserRowDeleted();
      await h.assertDriftCatalogTablesSeeded();
    });

    test('deletes encryption and HMAC keys, preserves DB passphrase', () async {
      await h.seedPopulatedUser();

      await h.signOutUseCase(NoParams());

      h.assertSecureStorage(
        encryptionKeyPresent: false,
        hmacKeyPresent: false,
        databasePassphrasePresent: true,
      );
    });

    test('resets sync/notification settings but preserves onboarding / theme / '
        'consent', () async {
      await h.seedPopulatedUser();

      await h.signOutUseCase(NoParams());

      h
        ..assertSyncSettingsReset()
        ..assertSettings(
          onboardingCompleted: true,
          lastSyncTime: DateTime.fromMillisecondsSinceEpoch(0).toUtc(),
          themeMode: ThemeMode.dark,
          analyticsConsent: true,
          habitReminderEnabled: false,
        );
    });

    test('signs out of Firebase', () async {
      await h.seedPopulatedUser();

      await h.signOutUseCase(NoParams());

      h.assertFirebaseSignedOut();
    });

    test(
      'logs signOut analytics event and clears onboarding user properties',
      () async {
        await h.seedPopulatedUser();

        await h.signOutUseCase(NoParams());

        h
          ..assertAnalyticsEventLogged(const AnalyticsEvent.signOut())
          ..assertAnalyticsUserPropertiesCleared();
      },
    );

    test('cancels all pending notifications', () async {
      await h.seedPopulatedUser();

      await h.signOutUseCase(NoParams());

      h.assertNotificationsCancelled();
    });

    test('resets Firebase Analytics device state', () async {
      await h.seedPopulatedUser();

      await h.signOutUseCase(NoParams());

      h.assertAnalyticsResetDataCalled();
    });

    test('clears cached images (profile pictures / habit banners)', () async {
      await h.seedPopulatedUser();

      await h.signOutUseCase(NoParams());

      h.assertImageCacheCleared();
    });
  });

  group('SignOutUseCase preconditions', () {
    test(
      'returns Failure and does not wipe when user is not signed in',
      () async {
        await h.seedPopulatedUser();
        when(
          () => h.mockAuth.isSignedIn(),
        ).thenAnswer((_) async => const Success(false));

        final result = await h.signOutUseCase(NoParams());

        expect(result, isA<Failure<void>>());
        h.assertSecureStorage(
          encryptionKeyPresent: true,
          hmacKeyPresent: true,
        );
        verifyNever(() => h.mockAuth.firebaseSignOut());
      },
    );
  });

  group('SignOutUseCase idempotency', () {
    test(
      'second call on already-clean state returns Failure (guard: no user)',
      () async {
        await h.seedPopulatedUser();

        await h.signOutUseCase(NoParams());

        // Production Firebase flips to signedIn=false after sign-out. The
        // mock does not, so simulate it manually.
        when(
          () => h.mockAuth.isSignedIn(),
        ).thenAnswer((_) async => const Success(false));

        final second = await h.signOutUseCase(NoParams());

        expect(
          second,
          isA<Failure<void>>(),
          reason:
              'second sign-out must hit the isSignedIn guard, not double-wipe',
        );
      },
    );
  });

  group('SignOutUseCase exception handling', () {
    test('returns Failure when isSignedIn returns Failure', () async {
      await h.seedPopulatedUser();
      when(
        () => h.mockAuth.isSignedIn(),
      ).thenAnswer((_) async => const Failure<bool>('auth plugin error'));

      final result = await h.signOutUseCase(NoParams());

      expect(result, isA<Failure<void>>());
      verifyNever(() => h.mockAuth.firebaseSignOut());
      h.assertSecureStorage(encryptionKeyPresent: true);
    });

    test('returns Failure when firebaseSignOut throws an exception', () async {
      // Use-case's outer on Exception catch converts throws to Failure.
      await h.seedPopulatedUser();
      when(
        () => h.mockAuth.firebaseSignOut(),
      ).thenThrow(Exception('Firebase plugin crashed'));

      final result = await h.signOutUseCase(NoParams());

      expect(result, isA<Failure<void>>());
      // Exception aborted before clearUserState, no wipe ran.
      h.assertSecureStorage(encryptionKeyPresent: true);
    });
  });

  group('SignOutUseCase, PendingPostResetSyncHolder leak fix', () {
    test('clears PendingPostResetSyncHolder static flag on sign-out', () async {
      await h.seedPopulatedUser();
      // Flag set before the router consumed it must not leak past sign-out.
      PendingPostResetSyncHolder().markPending(
        snackbarMessage: 'Your account was reset on another device.',
      );

      await h.signOutUseCase(NoParams());

      expect(
        PendingPostResetSyncHolder().isPending,
        isFalse,
        reason:
            'PendingPostResetSyncHolder must be cleared on sign-out - '
            'otherwise the flag survives getIt.reset() and misroutes the '
            'next sign-in to PostRecoverySyncRoute.',
      );
    });
  });
}
