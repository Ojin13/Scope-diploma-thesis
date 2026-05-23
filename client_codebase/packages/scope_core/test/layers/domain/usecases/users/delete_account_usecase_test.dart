import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/users/delete_account_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockRemoteDbDataSource mockRemoteDbDataSource;
  late MockAuthRepository mockAuthRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockSessionCleanupService mockSessionCleanupService;
  late DeleteAccountUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRemoteDbDataSource = MockRemoteDbDataSource();
    mockAuthRepository = MockAuthRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockSessionCleanupService = MockSessionCleanupService();

    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockSessionCleanupService.clearUserState(
        clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
      ),
    ).thenAnswer((_) async {});

    useCase = DeleteAccountUseCase(
      mockRemoteDbDataSource,
      mockAuthRepository,
      mockAnalyticsService,
      mockSessionCleanupService,
    );
  });

  void stubAllSuccess() {
    when(
      () => mockAuthRepository.revokeAppleTokenIfNeeded(),
    ).thenAnswer((_) async => const Success<void>(null));

    when(
      () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
    ).thenAnswer((_) async => const Success<void>(null));

    when(
      () => mockRemoteDbDataSource.deleteCurrentUserAccount(),
    ).thenAnswer((_) async => const Success<void>(null));

    when(
      () => mockAuthRepository.deleteAccount(),
    ).thenAnswer((_) async => const Success<void>(null));
  }

  group('DeleteAccountUseCase', () {
    test(
      'returns Success when all operations succeed',
      () async {
        stubAllSuccess();

        final result = await useCase.call(NoParams());

        expect(result, isA<Success<void>>());
        verify(
          () => mockAuthRepository.revokeAppleTokenIfNeeded(),
        ).called(1);
        verify(
          () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
        ).called(1);
        verify(
          () => mockRemoteDbDataSource.deleteCurrentUserAccount(),
        ).called(1);
        verify(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: true,
          ),
        ).called(1);
        verify(() => mockAuthRepository.deleteAccount()).called(1);
      },
    );

    test(
      'returns Failure and aborts when Apple token revocation fails',
      () async {
        when(
          () => mockAuthRepository.revokeAppleTokenIfNeeded(),
        ).thenAnswer(
          (_) async => const Failure<void>(
            'Apple token revocation cancelled by user',
          ),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Apple token revocation cancelled by user',
        );

        verifyNever(
          () => mockRemoteDbDataSource.deleteCurrentUserAccount(),
        );
        verifyNever(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
          ),
        );
        verifyNever(() => mockAuthRepository.deleteAccount());
      },
    );

    test(
      'returns Failure and aborts when Google re-authentication fails',
      () async {
        when(
          () => mockAuthRepository.revokeAppleTokenIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
        ).thenAnswer(
          (_) async => const Failure<void>(
            'Google re-authentication cancelled by user',
          ),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Google re-authentication cancelled by user',
        );

        verifyNever(
          () => mockRemoteDbDataSource.deleteCurrentUserAccount(),
        );
        verifyNever(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
          ),
        );
        verifyNever(() => mockAuthRepository.deleteAccount());
      },
    );

    test(
      'returns Failure when remote data source returns Failure',
      () async {
        when(
          () => mockAuthRepository.revokeAppleTokenIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockRemoteDbDataSource.deleteCurrentUserAccount(),
        ).thenAnswer(
          (_) async =>
              const Failure<void>('Failed to delete account on server'),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).message,
          'Failed to delete account on server',
        );
        verifyNever(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
          ),
        );
        verifyNever(() => mockAuthRepository.deleteAccount());
      },
    );

    test(
      'returns Failure when remote data source throws exception',
      () async {
        when(
          () => mockAuthRepository.revokeAppleTokenIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockRemoteDbDataSource.deleteCurrentUserAccount(),
        ).thenThrow(Exception('Network error'));

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
        expect((result as Failure).message, 'Failed to delete account');
        verifyNever(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
          ),
        );
      },
    );

    test(
      'delegates state cleanup to SessionCleanupService on success',
      () async {
        stubAllSuccess();

        await useCase.call(NoParams());

        verify(
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: true,
          ),
        ).called(1);
      },
    );

    test(
      'deletes Firebase account before wiping local state so the router '
      'does not flash AccountRecoveryPage',
      () async {
        stubAllSuccess();

        await useCase.call(NoParams());

        verifyInOrder([
          () => mockAuthRepository.deleteAccount(),
          () => mockSessionCleanupService.clearUserState(
            clearOnboardingCompletion: true,
          ),
        ]);
      },
    );
  });
}
