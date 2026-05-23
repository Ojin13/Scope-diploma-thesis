import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockAnalyticsService mockAnalyticsService;
  late MockSessionCleanupService mockSessionCleanupService;
  late SignOutUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockAnalyticsService = MockAnalyticsService();
    mockSessionCleanupService = MockSessionCleanupService();

    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});

    when(
      () => mockSessionCleanupService.clearUserState(
        clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
      ),
    ).thenAnswer((_) async {});

    useCase = SignOutUseCase(
      mockAuthRepository,
      mockAnalyticsService,
      mockSessionCleanupService,
    );
  });

  group('SignOutUseCase', () {
    test(
      'returns Success when user is signed in and sign out succeeds',
      () async {
        // Arrange
        when(
          () => mockAuthRepository.isSignedIn(),
        ).thenAnswer((_) async => const Success<bool>(true));

        when(
          () => mockAuthRepository.firebaseSignOut(),
        ).thenAnswer((_) async => const Success<void>(null));

        // Act
        final result = await useCase.call(NoParams());

        // Assert
        expect(result, isA<Success<void>>());
        verify(() => mockAuthRepository.isSignedIn()).called(1);
        verify(() => mockAuthRepository.firebaseSignOut()).called(1);
        verify(
          () => mockSessionCleanupService.clearUserState(),
        ).called(1);
      },
    );

    test('returns Failure when user is not signed in', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(false));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'No user is currently signed in');
      verifyNever(() => mockAuthRepository.firebaseSignOut());
      verifyNever(
        () => mockSessionCleanupService.clearUserState(
          clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
        ),
      );
    });

    test('returns Failure when isSignedIn check fails', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Failure<bool>('Auth error'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'No user is currently signed in');
      verifyNever(() => mockAuthRepository.firebaseSignOut());
      verifyNever(
        () => mockSessionCleanupService.clearUserState(
          clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
        ),
      );
    });

    test('returns Failure when signOut fails', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(true));

      when(
        () => mockAuthRepository.firebaseSignOut(),
      ).thenAnswer((_) async => const Failure<void>('Sign out error'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<void>>());
      verifyNever(
        () => mockSessionCleanupService.clearUserState(
          clearOnboardingCompletion: any(named: 'clearOnboardingCompletion'),
        ),
      );
    });

    test('returns Failure when an exception is thrown', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'Failed to sign out user');
    });

    test(
      'delegates state cleanup to SessionCleanupService on successful sign out',
      () async {
        // Arrange
        when(
          () => mockAuthRepository.isSignedIn(),
        ).thenAnswer((_) async => const Success<bool>(true));
        when(
          () => mockAuthRepository.firebaseSignOut(),
        ).thenAnswer((_) async => const Success<void>(null));

        // Act
        await useCase.call(NoParams());

        // Assert
        verify(
          () => mockSessionCleanupService.clearUserState(),
        ).called(1);
      },
    );
  });
}
