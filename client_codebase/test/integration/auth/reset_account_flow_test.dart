import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';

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

  group('ResetAccountUseCase identity-preserving wipe', () {
    test(
      'calls backend reset, wipes user-owned rows, preserves user row with '
      'progression zeroed',
      () async {
        await h.seedPopulatedUser();

        final result = await h.resetAccountUseCase(NoParams());

        expect(result, isA<Success<void>>());
        verify(() => h.mockRemote.resetCurrentUserAccount()).called(1);
        await h.assertNoUserResidue(userRowPreserved: true);
        await h.assertUserRowPreservedWithProgressionZeroed();
        await h.assertDriftCatalogTablesSeeded();
      },
    );

    test('preserves encryption key, HMAC key, and DB passphrase', () async {
      await h.seedPopulatedUser();

      await h.resetAccountUseCase(NoParams());

      h.assertSecureStorage(
        encryptionKeyPresent: true,
        hmacKeyPresent: true,
        databasePassphrasePresent: true,
      );
    });

    test(
      'preserves onboarding / theme / consent; resets sync settings only',
      () async {
        await h.seedPopulatedUser();

        await h.resetAccountUseCase(NoParams());

        h
          ..assertSyncSettingsReset()
          ..assertSettings(
            onboardingCompleted: true,
            lastSyncTime: DateTime.fromMillisecondsSinceEpoch(0).toUtc(),
            themeMode: ThemeMode.dark,
            analyticsConsent: true,
            habitReminderEnabled: false,
          );
        expect(
          h.settingsRepo.resetOnboardingCompletionCallCount,
          0,
          reason: 'onboarding flag must NOT be cleared on reset',
        );
      },
    );

    test('does NOT sign out of Firebase', () async {
      await h.seedPopulatedUser();

      await h.resetAccountUseCase(NoParams());

      verifyNever(() => h.mockAuth.firebaseSignOut());
      verifyNever(() => h.mockAuth.deleteAccount());
    });

    test('logs accountReset analytics event', () async {
      await h.seedPopulatedUser();

      await h.resetAccountUseCase(NoParams());

      h.assertAnalyticsEventLogged(const AnalyticsEvent.accountReset());
    });

    test(
      'preserves analytics user properties (same user, same device)',
      () async {
        await h.seedPopulatedUser();

        await h.resetAccountUseCase(NoParams());

        h.assertAnalyticsUserPropertiesPreserved();
      },
    );

    test(
      'does NOT reset Firebase Analytics device state '
      '(same user continues - preserve userId / app instance ID)',
      () async {
        await h.seedPopulatedUser();

        await h.resetAccountUseCase(NoParams());

        h.assertAnalyticsResetDataNotCalled();
      },
    );

    test(
      'clears cached images (profile + banners refer to wiped data)',
      () async {
        await h.seedPopulatedUser();

        await h.resetAccountUseCase(NoParams());

        h.assertImageCacheCleared();
      },
    );

    test(
      'cancels all pending notifications so stale reminders do not fire '
      'against deleted habits / goals / quests',
      () async {
        await h.seedPopulatedUser();

        await h.resetAccountUseCase(NoParams());

        h.assertNotificationsCancelled();
      },
    );
  });

  group('ResetAccountUseCase re-auth branches', () {
    test('aborts before backend call when Apple re-auth fails', () async {
      await h.seedPopulatedUser();
      when(() => h.mockAuth.reauthenticateWithAppleIfNeeded()).thenAnswer(
        (_) async => const Failure<void>('Apple re-auth cancelled'),
      );

      final result = await h.resetAccountUseCase(NoParams());

      expect(result, isA<Failure<void>>());
      verifyNever(() => h.mockRemote.resetCurrentUserAccount());
      final users = await h.database.select(h.database.usersTable).get();
      expect(users.single.goldAmount, 500);
      expect(users.single.expAmount, 1500);
    });

    test('aborts before backend call when Google re-auth fails', () async {
      await h.seedPopulatedUser();
      when(() => h.mockAuth.reauthenticateWithGoogleIfNeeded()).thenAnswer(
        (_) async => const Failure<void>('Google re-auth cancelled'),
      );

      final result = await h.resetAccountUseCase(NoParams());

      expect(result, isA<Failure<void>>());
      verifyNever(() => h.mockRemote.resetCurrentUserAccount());
    });
  });

  group('ResetAccountUseCase exception handling', () {
    test(
      'returns Failure when backend resetCurrentUserAccount throws an '
      'exception (not just returns Failure)',
      () async {
        await h.seedPopulatedUser();
        when(
          () => h.mockRemote.resetCurrentUserAccount(),
        ).thenThrow(Exception('Network timeout'));

        final result = await h.resetAccountUseCase(NoParams());

        expect(result, isA<Failure<void>>());
        final users = await h.database.select(h.database.usersTable).get();
        expect(users.single.goldAmount, 500);
      },
    );
  });

  group('ResetAccountUseCase backend failure', () {
    test('aborts before local wipe when backend reset fails', () async {
      await h.seedPopulatedUser();
      when(() => h.mockRemote.resetCurrentUserAccount()).thenAnswer(
        (_) async => const Failure<DateTime?>('Backend unreachable'),
      );

      final result = await h.resetAccountUseCase(NoParams());

      expect(result, isA<Failure<void>>());
      h.assertSecureStorage(encryptionKeyPresent: true);
      final users = await h.database.select(h.database.usersTable).get();
      expect(users.single.goldAmount, 500);
    });
  });
}
