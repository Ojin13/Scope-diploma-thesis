import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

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

  group('Stale-state cleanup', () {
    // Fires when Firebase emits null but local state looks populated. Calls
    // clearUserState directly, skipping the guard, Firebase sign-out, and
    // analytics.
    test(
      'clearUserState called directly (branch B) wipes local state without '
      'touching Firebase or logging signOut analytics',
      () async {
        await h.seedPopulatedUser();

        await h.sessionCleanupService.clearUserState();

        await h.assertNoUserResidue();
        await h.assertUserRowDeleted();

        h
          ..assertSecureStorage(
            encryptionKeyPresent: false,
            hmacKeyPresent: false,
            databasePassphrasePresent: true,
          )
          ..assertSettings(onboardingCompleted: true)
          ..assertSyncSettingsReset()
          ..assertNotificationsCancelled()
          ..assertAnalyticsUserPropertiesCleared();

        verifyNever(() => h.mockAuth.firebaseSignOut());
        verifyNever(() => h.mockAuth.deleteAccount());

        verifyNever(() => h.mockAnalytics.logEvent(any()));
      },
    );
  });
}
