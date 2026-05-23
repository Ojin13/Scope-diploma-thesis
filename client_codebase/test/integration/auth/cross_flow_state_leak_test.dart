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

  group('Cross-flow transitions', () {
    test(
      'reset then sign-out: encryption key that reset preserved is wiped '
      'by sign-out',
      () async {
        // Reset keeps identity, sign-out fully erases. Running both in
        // sequence must end up like a fresh sign-out.
        await h.seedPopulatedUser();

        final resetResult = await h.resetAccountUseCase(NoParams());
        expect(resetResult, isA<Success<void>>());
        h.assertSecureStorage(
          encryptionKeyPresent: true,
          hmacKeyPresent: true,
        );
        await h.assertUserRowPreservedWithProgressionZeroed();

        final signOutResult = await h.signOutUseCase(NoParams());
        expect(signOutResult, isA<Success<void>>());
        h.assertSecureStorage(
          encryptionKeyPresent: false,
          hmacKeyPresent: false,
          databasePassphrasePresent: true,
        );
        await h.assertUserRowDeleted();
        await h.assertNoUserResidue();
      },
    );

    test(
      'remote-reset then sign-out: static PendingPostResetSyncHolder flag '
      'is cleared along the way so it does not leak into next session',
      () async {
        // applyRemoteReset sets no flag itself, the AuthBloc handler does.
        // We simulate the handler's mark step here.
        await h.seedPopulatedUser();
        PendingPostResetSyncHolder().markPending(
          snackbarMessage: 'Your account was reset on another device.',
        );

        await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());
        // Reset flows do not clear the flag, the router consumes it.
        expect(PendingPostResetSyncHolder().isPending, isTrue);

        await h.signOutUseCase(NoParams());
        expect(
          PendingPostResetSyncHolder().isPending,
          isFalse,
          reason:
              'sign-out must clear the holder regardless of how the flag '
              'was set so a subsequent sign-in lands on the home page',
        );
      },
    );

    test(
      'reset then delete: user can still delete after resetting',
      () async {
        // Reset zeroes progression but keeps the account. Delete must still
        // work cleanly afterwards.
        await h.seedPopulatedUser();

        final resetResult = await h.resetAccountUseCase(NoParams());
        expect(resetResult, isA<Success<void>>());

        final deleteResult = await h.deleteAccountUseCase(NoParams());
        expect(deleteResult, isA<Success<void>>());

        await h.assertUserRowDeleted();
        await h.assertNoUserResidue();
        h.assertSecureStorage(
          encryptionKeyPresent: false,
          hmacKeyPresent: false,
        );
      },
    );

    test(
      'delete then delete: second call no-ops (Firebase account already gone)',
      () async {
        await h.seedPopulatedUser();

        final first = await h.deleteAccountUseCase(NoParams());
        expect(first, isA<Success<void>>());

        // Simulate the Firebase account already being gone. Second attempt
        // must reach Firebase deleteAccount and tolerate the Failure.
        when(() => h.mockAuth.deleteAccount()).thenAnswer(
          (_) async => const Failure<void>('user-not-found'),
        );

        final second = await h.deleteAccountUseCase(NoParams());

        // Firebase delete failure is tolerated, local wipe still runs.
        expect(second, isA<Success<void>>());
      },
    );

    test(
      'reset preserves PendingPostResetSyncHolder across multiple resets',
      () async {
        // The handler sets the holder before reset, the reset primitive
        // must not clear it. The router guard does that.
        await h.seedPopulatedUser();
        PendingPostResetSyncHolder().markPending(
          snackbarMessage: 'first remote reset',
        );

        await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());
        expect(PendingPostResetSyncHolder().isPending, isTrue);

        await h.applyRemoteResetUseCase(const ApplyRemoteResetParams());
        expect(PendingPostResetSyncHolder().isPending, isTrue);
      },
    );

    test(
      'sign-out twice in a row: second call hits isSignedIn guard, no crash',
      () async {
        await h.seedPopulatedUser();

        await h.signOutUseCase(NoParams());
        // The real repo flips to signed-out after the first call, our mock
        // does not, so simulate it manually.
        when(
          () => h.mockAuth.isSignedIn(),
        ).thenAnswer((_) async => const Success(false));

        final second = await h.signOutUseCase(NoParams());

        expect(
          second,
          isA<Failure<void>>(),
          reason: 'second sign-out must gracefully refuse, not double-wipe',
        );
      },
    );
  });
}
