import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/scope_core.dart';

import '../../helpers/test_helpers.dart';
import 'helpers/auth_cleanup_integration_test_harness.dart';

// Catch-all regression: any new user-owned table not added to the wipe path
// shows up as a row-count delta and fails the test with the table name.
void main() {
  late AuthCleanupIntegrationTestHarness h;

  setUpAll(initTestEnvironment);

  setUp(() async {
    h = AuthCleanupIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('Deep wipe - no residue across any user-owned table (full-wipe)', () {
    final fullWipeFlows = <String, Future<Result<void>> Function()>{
      'SignOutUseCase': () => h.signOutUseCase(NoParams()),
      'DeleteAccountUseCase': () => h.deleteAccountUseCase(NoParams()),
      'DeleteAnonymousAccountUseCase': () =>
          h.deleteAnonymousAccountUseCase(NoParams()),
      'ApplyRemoteAccountDeletionUseCase': () =>
          h.applyRemoteAccountDeletionUseCase(NoParams()),
    };

    for (final entry in fullWipeFlows.entries) {
      test(
        '${entry.key}: every user-owned table is wiped to catalog baseline',
        () async {
          await h.seedPopulatedUser();

          final result = await entry.value();

          expect(
            result,
            isA<Success<void>>(),
            reason: '${entry.key} should succeed on happy path',
          );
          await h.assertNoUserResidue();
          await h.assertDriftCatalogTablesSeeded();
        },
      );
    }
  });

  group(
    'Deep wipe - no residue across any user-owned table (identity-preserving)',
    () {
      final resetFlows = <String, Future<Result<void>> Function()>{
        'ResetAccountUseCase': () => h.resetAccountUseCase(NoParams()),
        'ApplyRemoteResetUseCase': () =>
            h.applyRemoteResetUseCase(const ApplyRemoteResetParams()),
      };

      for (final entry in resetFlows.entries) {
        test(
          '${entry.key}: every user-owned table is wiped - only user row survives',
          () async {
            await h.seedPopulatedUser();

            final result = await entry.value();

            expect(result, isA<Success<void>>());
            await h.assertNoUserResidue(userRowPreserved: true);
            await h.assertUserRowPreservedWithProgressionZeroed();
            await h.assertDriftCatalogTablesSeeded();
          },
        );
      }
    },
  );

  group('Deep wipe - SessionCleanupService primitive direct call', () {
    test(
      'clearUserState (used by stale-state cleanup) leaves no residue',
      () async {
        await h.seedPopulatedUser();

        await h.sessionCleanupService.clearUserState();

        await h.assertNoUserResidue();
      },
    );

    test(
      'clearUserStateForAccountReset leaves no residue (user row preserved)',
      () async {
        await h.seedPopulatedUser();

        await h.sessionCleanupService.clearUserStateForAccountReset();

        await h.assertNoUserResidue(userRowPreserved: true);
      },
    );
  });
}
