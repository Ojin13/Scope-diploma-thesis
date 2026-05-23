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

  group('ApplyRemoteResetUseCase identity-preserving wipe', () {
    test(
      'wipes user-owned rows and preserves user row with progression zeroed '
      '- no backend call',
      () async {
        await h.seedPopulatedUser();

        final result = await h.applyRemoteResetUseCase(
          const ApplyRemoteResetParams(),
        );

        expect(result, isA<Success<void>>());
        // Server already reset, client must not call it again.
        verifyNever(() => h.mockRemote.resetCurrentUserAccount());
        await h.assertNoUserResidue(userRowPreserved: true);
        await h.assertUserRowPreservedWithProgressionZeroed();
        await h.assertDriftCatalogTablesSeeded();
      },
    );

    test('does not re-authenticate (not a user-initiated flow)', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

      verifyNever(() => h.mockAuth.reauthenticateWithAppleIfNeeded());
      verifyNever(() => h.mockAuth.reauthenticateWithGoogleIfNeeded());
      verifyNever(() => h.mockAuth.revokeAppleTokenIfNeeded());
    });

    test('preserves encryption key, HMAC key, and DB passphrase', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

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

        await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

        h
          ..assertSyncSettingsReset()
          ..assertSettings(
            onboardingCompleted: true,
            lastSyncTime: DateTime.fromMillisecondsSinceEpoch(0).toUtc(),
            themeMode: ThemeMode.dark,
            analyticsConsent: true,
          );
        expect(h.settingsRepo.resetOnboardingCompletionCallCount, 0);
      },
    );

    test('does NOT sign out of Firebase', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

      verifyNever(() => h.mockAuth.firebaseSignOut());
      verifyNever(() => h.mockAuth.deleteAccount());
    });

    test(
      'logs remoteResetApplied analytics event (distinct from self-reset)',
      () async {
        await h.seedPopulatedUser();

        await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

        h.assertAnalyticsEventLogged(
          const AnalyticsEvent.remoteResetApplied(),
        );
      },
    );

    test('preserves analytics user properties', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

      h.assertAnalyticsUserPropertiesPreserved();
    });

    test('does NOT reset Firebase Analytics device state', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

      h.assertAnalyticsResetDataNotCalled();
    });

    test('clears cached images', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

      h.assertImageCacheCleared();
    });

    test('cancels all pending notifications (same as self-reset)', () async {
      await h.seedPopulatedUser();

      await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());

      h.assertNotificationsCancelled();
    });
  });
}
