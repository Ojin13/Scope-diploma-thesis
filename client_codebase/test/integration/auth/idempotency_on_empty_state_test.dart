import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';

import '../../helpers/test_helpers.dart';
import 'helpers/auth_cleanup_integration_test_harness.dart';

// Every wipe flow must handle already-clean state. Tests skip
// seedPopulatedUser, so the DB only has the minimal test user and catalog.
void main() {
  late AuthCleanupIntegrationTestHarness h;

  setUpAll(initTestEnvironment);

  setUp(() async {
    h = AuthCleanupIntegrationTestHarness();
    await h.setUp();
  });

  tearDown(() async => h.tearDown());

  group('Idempotent wipe on empty state, full-wipe flows', () {
    test('SignOutUseCase succeeds when no user data exists', () async {
      final result = await h.signOutUseCase(NoParams());

      expect(result, isA<Success<void>>());
      await h.assertNoUserResidue();
    });

    test('DeleteAccountUseCase succeeds when no user data exists', () async {
      final result = await h.deleteAccountUseCase(NoParams());

      expect(result, isA<Success<void>>());
      await h.assertNoUserResidue();
    });

    test(
      'DeleteAnonymousAccountUseCase succeeds when no user data exists',
      () async {
        final result = await h.deleteAnonymousAccountUseCase(NoParams());

        expect(result, isA<Success<void>>());
        await h.assertNoUserResidue();
      },
    );

    test(
      'ApplyRemoteAccountDeletionUseCase succeeds when no user data exists',
      () async {
        final result = await h.applyRemoteAccountDeletionUseCase(NoParams());

        expect(result, isA<Success<void>>());
        await h.assertNoUserResidue();
      },
    );
  });

  group('Idempotent wipe on empty state, reset flows', () {
    test(
      'ResetAccountUseCase succeeds when no user data exists (user row '
      'still preserved)',
      () async {
        final result = await h.resetAccountUseCase(NoParams());

        expect(result, isA<Success<void>>());
        await h.assertNoUserResidue(userRowPreserved: true);
      },
    );

    test('ApplyRemoteResetUseCase succeeds when no user data exists', () async {
      final result = await h.applyRemoteResetUseCase(
        const ApplyRemoteResetParams(),
      );

      expect(result, isA<Success<void>>());
      await h.assertNoUserResidue(userRowPreserved: true);
    });
  });

  group(
    'SessionCleanupService primitives are idempotent on clean state',
    () {
      test('clearUserState can be called twice in a row', () async {
        await h.sessionCleanupService.clearUserState();
        await h.sessionCleanupService.clearUserState();

        await h.assertNoUserResidue();
        verify(
          () => h.mockAnalytics.resetData(),
        ).called(greaterThanOrEqualTo(2));
      });

      test(
        'clearUserStateForAccountReset can be called twice in a row',
        () async {
          final first = await h.sessionCleanupService
              .clearUserStateForAccountReset();
          final second = await h.sessionCleanupService
              .clearUserStateForAccountReset();

          expect(first, isA<Success<void>>());
          expect(second, isA<Success<void>>());
          await h.assertNoUserResidue(userRowPreserved: true);
        },
      );
    },
  );
}
