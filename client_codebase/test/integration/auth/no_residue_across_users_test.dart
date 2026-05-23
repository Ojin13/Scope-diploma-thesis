import 'package:flutter/material.dart' show ThemeMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/scope_core.dart';

import '../../helpers/test_helpers.dart';
import 'helpers/auth_cleanup_integration_test_harness.dart';

void main() {
  late AuthCleanupIntegrationTestHarness h;
  const userB = 'user-b-id';

  setUpAll(initTestEnvironment);

  setUp(() async {
    h = AuthCleanupIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('No residue across users, full-wipe flows', () {
    final flows = <String, Future<Result<void>> Function()>{
      'SignOutUseCase': () => h.signOutUseCase(NoParams()),
      'DeleteAccountUseCase': () => h.deleteAccountUseCase(NoParams()),
      'DeleteAnonymousAccountUseCase': () =>
          h.deleteAnonymousAccountUseCase(NoParams()),
      'ApplyRemoteAccountDeletionUseCase': () =>
          h.applyRemoteAccountDeletionUseCase(NoParams()),
    };

    for (final entry in flows.entries) {
      test(
        '${entry.key}: no User A row survives when User B signs in afterwards',
        () async {
          await h.seedPopulatedUser();
          await entry.value();
          await h.seedNextUser(userId: userB);

          await h.assertNoRowsForUser(
            AuthCleanupIntegrationTestHarness.kTestUserId,
          );

          final users = await h.database.select(h.database.usersTable).get();
          expect(users, hasLength(1));
          expect(users.single.id, userB);
        },
      );
    }

    test(
      'Secure storage does not leak User A keys to the next session',
      () async {
        await h.seedPopulatedUser();

        await h.signOutUseCase(NoParams());

        // DB passphrase is app-scoped so it stays.
        h
          ..assertSecureStorage(
            encryptionKeyPresent: false,
            hmacKeyPresent: false,
          )
          ..assertSecureStorage(databasePassphrasePresent: true);
      },
    );

    test(
      'Settings do not leak User A preferences: gender / birth-year / '
      'habit reminder / quest notification / retrospection reminder / '
      'lastSeenWhatsNewAt',
      () async {
        await h.seedPopulatedUser();
        h.settingsRepo.lastSeenWhatsNewAt = DateTime.utc(2026, 3);

        await h.signOutUseCase(NoParams());

        h.assertSettings(
          habitReminderEnabled: false,
          lastSyncTime: DateTime.fromMillisecondsSinceEpoch(0).toUtc(),
        );
        expect(h.settingsRepo.questNotificationsEnabled, isFalse);
        expect(h.settingsRepo.retrospectionRemindersEnabled, isFalse);
        expect(h.settingsRepo.habitReminderMinuteOfDay, 0);
        expect(
          h.settingsRepo.onboardingProfile,
          isEmpty,
          reason:
              'gender or birthYear JSON must not persist into the next user',
        );
        expect(
          h.settingsRepo.lastSeenWhatsNewAt,
          isNull,
          reason:
              'What-is-new timestamp is user-scoped, must reset so the next '
              'user sees the page',
        );

        h.assertSettings(
          themeMode: ThemeMode.dark,
          analyticsConsent: true,
        );
      },
    );

    test(
      'SignOut preserves onboarding flag (returning user skips onboarding)',
      () async {
        await h.seedPopulatedUser();

        await h.signOutUseCase(NoParams());

        // Sign-out keeps hasCompletedOnboarding so returning users skip it.
        h.assertSettings(onboardingCompleted: true);
      },
    );

    test(
      'DeleteAccount clears onboarding flag (any subsequent sign-in is a '
      'fresh start)',
      () async {
        await h.seedPopulatedUser();

        await h.deleteAccountUseCase(NoParams());

        h.assertSettings(onboardingCompleted: false);
      },
    );
  });

  group('No residue across users, identity-preserving reset flows', () {
    final flows = <String, Future<Result<void>> Function()>{
      'ResetAccountUseCase': () => h.resetAccountUseCase(NoParams()),
      'ApplyRemoteResetUseCase': () =>
          h.applyRemoteResetUseCase(const ApplyRemoteResetParams()),
    };

    for (final entry in flows.entries) {
      test(
        '${entry.key}: user row stays, all user-owned rows clear, '
        'settings reset',
        () async {
          await h.seedPopulatedUser();
          h.settingsRepo.lastSeenWhatsNewAt = DateTime.utc(2026, 3);

          await entry.value();

          await h.assertUserRowPreservedWithProgressionZeroed();
          await h.assertNoUserResidue(userRowPreserved: true);

          expect(h.settingsRepo.lastSeenWhatsNewAt, isNull);
          expect(h.settingsRepo.habitReminderEnabled, isFalse);
          expect(h.settingsRepo.onboardingProfile, isEmpty);

          // Identity preserved: encryption keys, onboarding, theme, consent.
          h
            ..assertSecureStorage(
              encryptionKeyPresent: true,
              hmacKeyPresent: true,
            )
            ..assertSettings(
              onboardingCompleted: true,
              themeMode: ThemeMode.dark,
              analyticsConsent: true,
            );
        },
      );
    }
  });
}
