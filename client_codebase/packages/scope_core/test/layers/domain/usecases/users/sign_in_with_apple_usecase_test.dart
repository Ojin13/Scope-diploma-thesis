import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/repository/auth/oauth_sign_in_result.dart';
import 'package:scope_core/layers/domain/usecases/users/sign_in_with_apple_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockPostAuthSetupService mockPostAuthSetupService;
  late SignInWithAppleUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockPostAuthSetupService = MockPostAuthSetupService();

    useCase = SignInWithAppleUseCase(
      mockAuthRepository,
      mockPostAuthSetupService,
    );
  });

  group('SignInWithAppleUseCase', () {
    group('cancellation', () {
      test(
        'returns Success(OAuthSignInCancelled) when user cancels sign-in',
        () async {
          when(
            () => mockAuthRepository.signInWithApple(),
          ).thenAnswer(
            (_) async => const Success<OAuthSignInResult?>(null),
          );

          final result = await useCase.call(NoParams());

          expect(result, isA<Success<OAuthSignInOutcome>>());
          expect(
            (result as Success<OAuthSignInOutcome>).value,
            isA<OAuthSignInCancelled>(),
          );

          verifyNever(() => mockAuthRepository.getCurrentUserIdOrThrow());
          verifyNever(
            () => mockPostAuthSetupService.setupUser(
              isNewUser: any(named: 'isNewUser'),
              userId: any(named: 'userId'),
              email: any(named: 'email'),
              userName: any(named: 'userName'),
              authMethod: any(named: 'authMethod'),
              appleUserIdentifier: any(named: 'appleUserIdentifier'),
            ),
          );
        },
      );
    });

    group('new user flow', () {
      test(
        'returns Success with recovery code when new user signs in',
        () async {
          final appleResult = OAuthSignInResult(
            isNewUser: true,
            email: 'apple@test.com',
            displayName: 'Apple User',
            providerUserId: 'apple-uid-123',
          );

          when(
            () => mockAuthRepository.signInWithApple(),
          ).thenAnswer((_) async => Success(appleResult));

          when(
            () => mockAuthRepository.getCurrentUserIdOrThrow(),
          ).thenReturn('user-id');

          when(
            () => mockPostAuthSetupService.setupUser(
              isNewUser: true,
              userId: 'user-id',
              email: 'apple@test.com',
              userName: 'Apple User',
              authMethod: EventAuthMethod.apple,
              appleUserIdentifier: 'apple-uid-123',
            ),
          ).thenAnswer(
            (_) async => const Success<OAuthSignInOutcome>(
              OAuthSignInNewUser(recoveryCode: 'recovery-code-123'),
            ),
          );

          final result = await useCase.call(NoParams());

          expect(result, isA<Success<OAuthSignInOutcome>>());
          final outcome = (result as Success<OAuthSignInOutcome>).value;
          expect(outcome, isA<OAuthSignInNewUser>());
          expect(
            (outcome as OAuthSignInNewUser).recoveryCode,
            'recovery-code-123',
          );

          verify(
            () => mockPostAuthSetupService.setupUser(
              isNewUser: true,
              userId: 'user-id',
              email: 'apple@test.com',
              userName: 'Apple User',
              authMethod: EventAuthMethod.apple,
              appleUserIdentifier: 'apple-uid-123',
            ),
          ).called(1);
        },
      );

      test(
        'returns Success(OAuthSignInExistingUser) when setupUser pivots '
        '(isNewUser was wrongly true for an existing backend account)',
        () async {
          final appleResult = OAuthSignInResult(
            isNewUser: true,
            email: 'apple@test.com',
            displayName: 'Apple User',
            providerUserId: 'apple-uid-123',
          );

          when(
            () => mockAuthRepository.signInWithApple(),
          ).thenAnswer((_) async => Success(appleResult));

          when(
            () => mockAuthRepository.getCurrentUserIdOrThrow(),
          ).thenReturn('user-id');

          // setupUser pivots when backend already has the user
          when(
            () => mockPostAuthSetupService.setupUser(
              isNewUser: true,
              userId: 'user-id',
              email: 'apple@test.com',
              userName: 'Apple User',
              authMethod: EventAuthMethod.apple,
              appleUserIdentifier: 'apple-uid-123',
            ),
          ).thenAnswer(
            (_) async =>
                const Success<OAuthSignInOutcome>(OAuthSignInExistingUser()),
          );

          final result = await useCase.call(NoParams());

          expect(result, isA<Success<OAuthSignInOutcome>>());
          expect(
            (result as Success<OAuthSignInOutcome>).value,
            isA<OAuthSignInExistingUser>(),
          );
        },
      );

      test('uses email prefix as userName when displayName is null', () async {
        final appleResult = OAuthSignInResult(
          isNewUser: true,
          email: 'john.doe@icloud.com',
          displayName: null,
        );

        when(
          () => mockAuthRepository.signInWithApple(),
        ).thenAnswer((_) async => Success(appleResult));

        when(
          () => mockAuthRepository.getCurrentUserIdOrThrow(),
        ).thenReturn('user-id');

        when(
          () => mockPostAuthSetupService.setupUser(
            isNewUser: any(named: 'isNewUser'),
            userId: any(named: 'userId'),
            email: any(named: 'email'),
            userName: any(named: 'userName'),
            authMethod: any(named: 'authMethod'),
            appleUserIdentifier: any(named: 'appleUserIdentifier'),
          ),
        ).thenAnswer(
          (_) async => const Success<OAuthSignInOutcome>(
            OAuthSignInNewUser(recoveryCode: 'recovery-code'),
          ),
        );

        await useCase.call(NoParams());

        verify(
          () => mockPostAuthSetupService.setupUser(
            isNewUser: true,
            userId: 'user-id',
            email: 'john.doe@icloud.com',
            userName: 'john.doe',
            authMethod: EventAuthMethod.apple,
          ),
        ).called(1);
      });
    });

    group('existing user flow', () {
      test(
        'returns Success(OAuthSignInExistingUser) when existing user signs in',
        () async {
          final appleResult = OAuthSignInResult(
            isNewUser: false,
            email: 'apple@test.com',
            displayName: 'Apple User',
            providerUserId: 'apple-uid-123',
          );

          when(
            () => mockAuthRepository.signInWithApple(),
          ).thenAnswer((_) async => Success(appleResult));

          when(
            () => mockAuthRepository.getCurrentUserIdOrThrow(),
          ).thenReturn('user-id');

          when(
            () => mockPostAuthSetupService.setupUser(
              isNewUser: false,
              userId: 'user-id',
              email: 'apple@test.com',
              userName: 'Apple User',
              authMethod: EventAuthMethod.apple,
              appleUserIdentifier: 'apple-uid-123',
            ),
          ).thenAnswer(
            (_) async =>
                const Success<OAuthSignInOutcome>(OAuthSignInExistingUser()),
          );

          final result = await useCase.call(NoParams());

          expect(result, isA<Success<OAuthSignInOutcome>>());
          expect(
            (result as Success<OAuthSignInOutcome>).value,
            isA<OAuthSignInExistingUser>(),
          );

          verify(
            () => mockPostAuthSetupService.setupUser(
              isNewUser: false,
              userId: 'user-id',
              email: 'apple@test.com',
              userName: 'Apple User',
              authMethod: EventAuthMethod.apple,
              appleUserIdentifier: 'apple-uid-123',
            ),
          ).called(1);
        },
      );

      test('returns Failure when setupUser fails', () async {
        final appleResult = OAuthSignInResult(
          isNewUser: false,
          email: 'apple@test.com',
          displayName: 'Apple User',
        );

        when(
          () => mockAuthRepository.signInWithApple(),
        ).thenAnswer((_) async => Success(appleResult));

        when(
          () => mockAuthRepository.getCurrentUserIdOrThrow(),
        ).thenReturn('user-id');

        when(
          () => mockPostAuthSetupService.setupUser(
            isNewUser: any(named: 'isNewUser'),
            userId: any(named: 'userId'),
            email: any(named: 'email'),
            userName: any(named: 'userName'),
            authMethod: any(named: 'authMethod'),
            appleUserIdentifier: any(named: 'appleUserIdentifier'),
          ),
        ).thenAnswer(
          (_) async => const Failure<OAuthSignInOutcome>(
            'User not found on server',
          ),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<OAuthSignInOutcome>>());
        expect((result as Failure).message, 'User not found on server');
      });
    });

    group('error handling', () {
      test('returns Failure when signInWithApple fails', () async {
        when(
          () => mockAuthRepository.signInWithApple(),
        ).thenAnswer(
          (_) async =>
              const Failure<OAuthSignInResult?>('Apple sign-in failed'),
        );

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<OAuthSignInOutcome>>());
        expect((result as Failure).message, 'Apple sign-in failed');
        verifyNever(() => mockAuthRepository.getCurrentUserIdOrThrow());
      });

      test('returns Failure when an exception is thrown', () async {
        when(
          () => mockAuthRepository.signInWithApple(),
        ).thenThrow(Exception('Network error'));

        final result = await useCase.call(NoParams());

        expect(result, isA<Failure<OAuthSignInOutcome>>());
        expect((result as Failure).message, 'Failed to sign in with Apple');
      });
    });
  });
}
