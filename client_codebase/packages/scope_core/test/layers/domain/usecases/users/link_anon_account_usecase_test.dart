import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/repository/auth/oauth_sign_in_result.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockUserRepository mockUserRepository;
  late MockPostAuthSetupService mockPostAuthSetupService;
  late LinkAnonAccountUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockUserRepository = MockUserRepository();
    mockPostAuthSetupService = MockPostAuthSetupService();

    useCase = LinkAnonAccountUseCase(
      mockAuthRepository,
      mockUserRepository,
      mockPostAuthSetupService,
    );
  });

  final anonymousUser = AppUser(
    id: 'anon-user-id',
    userName: 'Anonymous User',
    isAnonymous: true,
    email: '',
    isDeleted: false,
    goldAmount: 5,
    expAmount: 0,
  );

  final nonAnonymousUser = AppUser(
    id: 'user-id',
    userName: 'Regular User',
    isAnonymous: false,
    email: 'existing@test.com',
    isDeleted: false,
    goldAmount: 10,
    expAmount: 0,
  );

  final linkAccountResult = LinkAccountResult(
    user: anonymousUser.copyWith(
      isAnonymous: false,
      email: 'test@test.com',
      userName: 'Test User',
    ),
    recoveryCode: 'recovery-code',
  );

  void stubPreChecks() {
    when(
      () => mockAuthRepository.isSignedIn(),
    ).thenAnswer((_) async => const Success<bool>(true));

    when(
      () => mockUserRepository.getCurrentUser(),
    ).thenAnswer((_) async => Success<AppUser?>(anonymousUser));
  }

  void stubHandleAccountLink() {
    when(
      () => mockPostAuthSetupService.handleAccountLink(
        currentUser: any(named: 'currentUser'),
        email: any(named: 'email'),
        userName: any(named: 'userName'),
        linkMethod: any(named: 'linkMethod'),
      ),
    ).thenAnswer((_) async => Success(linkAccountResult));
  }

  group('common pre-checks', () {
    const method = LinkWithGoogle();

    test('returns Failure when user is not signed in', () async {
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(false));

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      expect((result as Failure).message, 'No user is currently signed in');
      verifyNever(() => mockUserRepository.getCurrentUser());
    });

    test('returns Failure when isSignedIn returns Failure', () async {
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Failure<bool>('Auth error'));

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      expect((result as Failure).message, 'No user is currently signed in');
    });

    test('returns Failure when getCurrentUser fails', () async {
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(true));

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Failure<AppUser?>('DB error'));

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      expect((result as Failure).message, 'Failed to get current user');
    });

    test('returns Failure when getCurrentUser returns null', () async {
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(true));

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Success<AppUser?>(null));

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      expect((result as Failure).message, 'Failed to get current user');
    });

    test('returns Failure when current user is not anonymous', () async {
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(true));

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success<AppUser?>(nonAnonymousUser));

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      expect((result as Failure).message, 'Current user is not anonymous');
    });

    test('returns Failure when an exception is thrown', () async {
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenThrow(Exception('Unexpected error'));

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      expect(
        (result as Failure).message,
        'Failed to link anonymous account',
      );
    });
  });

  group('LinkWithEmail', () {
    const method = LinkWithEmail(
      email: 'test@test.com',
      password: 'password123',
      userName: 'Test User',
    );

    test('returns Success when all steps succeed', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccount(
          email: method.email,
          password: method.password,
        ),
      ).thenAnswer((_) async => const Success<void>(null));
      stubHandleAccountLink();

      final result = await useCase.call(method);

      expect(result, isA<Success<LinkAccountResult?>>());
      final value = (result as Success<LinkAccountResult?>).value;
      expect(value!.recoveryCode, 'recovery-code');

      verify(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: anonymousUser,
          email: 'test@test.com',
          userName: 'Test User',
          linkMethod: EventAuthMethod.email,
        ),
      ).called(1);
    });

    test('returns Failure when linkAnonymousAccount fails', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccount(
          email: method.email,
          password: method.password,
        ),
      ).thenAnswer((_) async => const Failure<void>('Link failed'));

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      verifyNever(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: any(named: 'currentUser'),
          email: any(named: 'email'),
          userName: any(named: 'userName'),
          linkMethod: any(named: 'linkMethod'),
        ),
      );
    });

    test('returns Failure when handleAccountLink fails', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccount(
          email: method.email,
          password: method.password,
        ),
      ).thenAnswer((_) async => const Success<void>(null));

      when(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: any(named: 'currentUser'),
          email: any(named: 'email'),
          userName: any(named: 'userName'),
          linkMethod: any(named: 'linkMethod'),
        ),
      ).thenAnswer(
        (_) async => const Failure<LinkAccountResult>('Setup failed'),
      );

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
    });
  });

  group('LinkWithGoogle', () {
    const method = LinkWithGoogle();

    final googleSignInResult = OAuthSignInResult(
      isNewUser: false,
      email: 'google@test.com',
      displayName: 'Google User',
    );

    test('returns Success when all steps succeed', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccountWithGoogle(),
      ).thenAnswer((_) async => Success(googleSignInResult));
      stubHandleAccountLink();

      final result = await useCase.call(method);

      expect(result, isA<Success<LinkAccountResult?>>());

      verify(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: anonymousUser,
          email: 'google@test.com',
          userName: 'Google User',
          linkMethod: EventAuthMethod.google,
        ),
      ).called(1);
    });

    test('returns Success(null) when user cancels Google sign-in', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccountWithGoogle(),
      ).thenAnswer(
        (_) async => const Success<OAuthSignInResult?>(null),
      );

      final result = await useCase.call(method);

      expect(result, isA<Success<LinkAccountResult?>>());
      expect((result as Success<LinkAccountResult?>).value, isNull);
      verifyNever(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: any(named: 'currentUser'),
          email: any(named: 'email'),
          userName: any(named: 'userName'),
          linkMethod: any(named: 'linkMethod'),
        ),
      );
    });

    test('uses email prefix as userName when displayName is null', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccountWithGoogle(),
      ).thenAnswer(
        (_) async => Success(
          OAuthSignInResult(
            isNewUser: false,
            email: 'john.doe@test.com',
            displayName: null,
          ),
        ),
      );
      stubHandleAccountLink();

      await useCase.call(method);

      verify(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: anonymousUser,
          email: 'john.doe@test.com',
          userName: 'john.doe',
          linkMethod: EventAuthMethod.google,
        ),
      ).called(1);
    });

    test('returns Failure when Google linking fails', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccountWithGoogle(),
      ).thenAnswer(
        (_) async => const Failure<OAuthSignInResult?>('Google sign-in failed'),
      );

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      verifyNever(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: any(named: 'currentUser'),
          email: any(named: 'email'),
          userName: any(named: 'userName'),
          linkMethod: any(named: 'linkMethod'),
        ),
      );
    });
  });

  group('LinkWithApple', () {
    const method = LinkWithApple();

    final appleSignInResult = OAuthSignInResult(
      isNewUser: false,
      email: 'apple@test.com',
      displayName: 'Apple User',
    );

    test('returns Success when all steps succeed', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccountWithApple(),
      ).thenAnswer((_) async => Success(appleSignInResult));
      stubHandleAccountLink();

      final result = await useCase.call(method);

      expect(result, isA<Success<LinkAccountResult?>>());

      verify(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: anonymousUser,
          email: 'apple@test.com',
          userName: 'Apple User',
          linkMethod: EventAuthMethod.apple,
        ),
      ).called(1);
    });

    test('returns Success(null) when user cancels Apple sign-in', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccountWithApple(),
      ).thenAnswer(
        (_) async => const Success<OAuthSignInResult?>(null),
      );

      final result = await useCase.call(method);

      expect(result, isA<Success<LinkAccountResult?>>());
      expect((result as Success<LinkAccountResult?>).value, isNull);
      verifyNever(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: any(named: 'currentUser'),
          email: any(named: 'email'),
          userName: any(named: 'userName'),
          linkMethod: any(named: 'linkMethod'),
        ),
      );
    });

    test('uses email prefix as userName when displayName is null', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccountWithApple(),
      ).thenAnswer(
        (_) async => Success(
          OAuthSignInResult(
            isNewUser: false,
            email: 'john.doe@icloud.com',
            displayName: null,
          ),
        ),
      );
      stubHandleAccountLink();

      await useCase.call(method);

      verify(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: anonymousUser,
          email: 'john.doe@icloud.com',
          userName: 'john.doe',
          linkMethod: EventAuthMethod.apple,
        ),
      ).called(1);
    });

    test('returns Failure when Apple linking fails', () async {
      stubPreChecks();
      when(
        () => mockAuthRepository.linkAnonymousAccountWithApple(),
      ).thenAnswer(
        (_) async => const Failure<OAuthSignInResult?>('Apple sign-in failed'),
      );

      final result = await useCase.call(method);

      expect(result, isA<Failure<LinkAccountResult?>>());
      verifyNever(
        () => mockPostAuthSetupService.handleAccountLink(
          currentUser: any(named: 'currentUser'),
          email: any(named: 'email'),
          userName: any(named: 'userName'),
          linkMethod: any(named: 'linkMethod'),
        ),
      );
    });
  });
}
