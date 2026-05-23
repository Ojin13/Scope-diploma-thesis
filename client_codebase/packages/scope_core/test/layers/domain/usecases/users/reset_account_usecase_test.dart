import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/users/reset_account_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockRemoteDbDataSource mockRemoteDbDataSource;
  late MockAuthRepository mockAuthRepository;
  late MockSessionCleanupService mockSessionCleanupService;
  late MockAnalyticsService mockAnalyticsService;
  late MockUserRepository mockUserRepository;
  late ResetAccountUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockRemoteDbDataSource = MockRemoteDbDataSource();
    mockAuthRepository = MockAuthRepository();
    mockSessionCleanupService = MockSessionCleanupService();
    mockAnalyticsService = MockAnalyticsService();
    mockUserRepository = MockUserRepository();
    when(() => mockAnalyticsService.logEvent(any())).thenAnswer((_) async {});
    when(
      () => mockAnalyticsService.clearOnboardingUserProperties(),
    ).thenAnswer((_) async {});
    when(
      () => mockUserRepository.setCurrentUserLastResetAtUtc(any()),
    ).thenAnswer((_) async => const Success(null));
    useCase = ResetAccountUseCase(
      mockRemoteDbDataSource,
      mockAuthRepository,
      mockSessionCleanupService,
      mockAnalyticsService,
      mockUserRepository,
    );
  });

  void stubAllSuccess() {
    when(
      () => mockAuthRepository.reauthenticateWithAppleIfNeeded(),
    ).thenAnswer((_) async => const Success<void>(null));

    when(
      () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
    ).thenAnswer((_) async => const Success<void>(null));

    when(
      () => mockRemoteDbDataSource.resetCurrentUserAccount(),
    ).thenAnswer((_) async => const Success<DateTime?>(null));

    when(
      () => mockSessionCleanupService.clearUserStateForAccountReset(),
    ).thenAnswer((_) async => const Success<void>(null));
  }

  group('ResetAccountUseCase', () {
    test(
      'returns Success when all operations succeed',
      () async {
        stubAllSuccess();

        final result = await useCase.call(NoParams());

        expect(result, isA<Success<void>>());
        verify(
          () => mockAuthRepository.reauthenticateWithAppleIfNeeded(),
        ).called(1);
        verify(
          () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
        ).called(1);
        verify(
          () => mockRemoteDbDataSource.resetCurrentUserAccount(),
        ).called(1);
        verify(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        ).called(1);
        verify(() => mockAnalyticsService.logEvent(any())).called(1);
      },
    );

    test(
      'returns Failure when Apple re-authentication fails',
      () async {
        when(
          () => mockAuthRepository.reauthenticateWithAppleIfNeeded(),
        ).thenAnswer(
          (_) async => const Failure<void>('Apple re-auth cancelled'),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockRemoteDbDataSource.resetCurrentUserAccount(),
        );
        verifyNever(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        );
      },
    );

    test(
      'returns Failure when Google re-authentication fails',
      () async {
        when(
          () => mockAuthRepository.reauthenticateWithAppleIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
        ).thenAnswer(
          (_) async => const Failure<void>('Google re-auth cancelled'),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockRemoteDbDataSource.resetCurrentUserAccount(),
        );
        verifyNever(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        );
      },
    );

    test(
      'returns Failure when backend reset fails',
      () async {
        when(
          () => mockAuthRepository.reauthenticateWithAppleIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockRemoteDbDataSource.resetCurrentUserAccount(),
        ).thenAnswer(
          (_) async => const Failure<DateTime?>('Backend reset failed'),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
        verifyNever(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        );
      },
    );

    test(
      'returns Failure when backend throws exception',
      () async {
        when(
          () => mockAuthRepository.reauthenticateWithAppleIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.reauthenticateWithGoogleIfNeeded(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockRemoteDbDataSource.resetCurrentUserAccount(),
        ).thenThrow(Exception('Network error'));

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<void>>());
      },
    );

    test(
      'continues when settings reset fails (non-critical)',
      () async {
        stubAllSuccess();

        when(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        ).thenAnswer(
          (_) async => const Failure<void>('Settings reset failed'),
        );

        final result = await useCase.call(NoParams());

        // settings reset is non-critical
        expect(result, isA<Success<void>>());
        verify(
          () => mockSessionCleanupService.clearUserStateForAccountReset(),
        ).called(1);
      },
    );

    test(
      'does not clear onboarding analytics user properties on reset',
      () async {
        stubAllSuccess();

        await useCase.call(NoParams());

        verifyNever(
          () => mockAnalyticsService.clearOnboardingUserProperties(),
        );
      },
    );
  });
}
