import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockPostAuthSetupService mockPostAuthSetupService;
  late RegisterWithEmailUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockPostAuthSetupService = MockPostAuthSetupService();

    useCase = RegisterWithEmailUseCase(
      mockAuthRepository,
      mockPostAuthSetupService,
    );
  });

  final dto = UserRegistrationDto(
    email: 'test@test.com',
    password: 'password123',
    userName: 'Test User',
  );

  group('RegisterWithEmailUseCase', () {
    test('returns Success with recovery code when all steps succeed', () async {
      when(
        () => mockAuthRepository.signUpWithEmailAndPassword(
          email: dto.email,
          password: dto.password,
          userName: dto.userName,
        ),
      ).thenAnswer((_) async => const Success<void>(null));

      when(
        () => mockAuthRepository.getCurrentUserIdOrThrow(),
      ).thenReturn('user-id');

      when(
        () => mockPostAuthSetupService.setupNewUser(
          userId: 'user-id',
          email: dto.email,
          userName: dto.userName,
          authMethod: EventAuthMethod.email,
        ),
      ).thenAnswer((_) async => const Success('recovery-code'));

      final result = await useCase.call(dto);

      expect(result, isA<Success<String>>());
      expect((result as Success<String>).value, 'recovery-code');

      verify(
        () => mockAuthRepository.signUpWithEmailAndPassword(
          email: dto.email,
          password: dto.password,
          userName: dto.userName,
        ),
      ).called(1);
      verify(
        () => mockPostAuthSetupService.setupNewUser(
          userId: 'user-id',
          email: dto.email,
          userName: dto.userName,
          authMethod: EventAuthMethod.email,
        ),
      ).called(1);
    });

    test('returns Failure when auth signup fails', () async {
      when(
        () => mockAuthRepository.signUpWithEmailAndPassword(
          email: dto.email,
          password: dto.password,
          userName: dto.userName,
        ),
      ).thenAnswer((_) async => const Failure<void>('Email already in use'));

      final result = await useCase.call(dto);

      expect(result, isA<Failure<String>>());
      verifyNever(() => mockAuthRepository.getCurrentUserIdOrThrow());
      verifyNever(
        () => mockPostAuthSetupService.setupNewUser(
          userId: any(named: 'userId'),
          email: any(named: 'email'),
          userName: any(named: 'userName'),
          authMethod: any(named: 'authMethod'),
        ),
      );
    });

    test(
      'propagates errorCode from signUp Failure so the Bloc can differentiate',
      () async {
        when(
          () => mockAuthRepository.signUpWithEmailAndPassword(
            email: dto.email,
            password: dto.password,
            userName: dto.userName,
          ),
        ).thenAnswer(
          (_) async => const Failure<void>(
            'An account already exists with this email address',
            errorCode: ApiErrorCode.emailAlreadyInUse,
          ),
        );

        final result = await useCase.call(dto);

        expect(result, isA<Failure<String>>());
        expect(
          (result as Failure).errorCode,
          ApiErrorCode.emailAlreadyInUse,
        );
      },
    );

    test(
      'returns Failure when post-auth setup fails',
      () async {
        when(
          () => mockAuthRepository.signUpWithEmailAndPassword(
            email: dto.email,
            password: dto.password,
            userName: dto.userName,
          ),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.getCurrentUserIdOrThrow(),
        ).thenReturn('user-id');

        when(
          () => mockPostAuthSetupService.setupNewUser(
            userId: 'user-id',
            email: dto.email,
            userName: dto.userName,
            authMethod: EventAuthMethod.email,
          ),
        ).thenAnswer(
          (_) async => const Failure('Failed to create user: DB error'),
        );

        final result = await useCase.call(dto);

        expect(result, isA<Failure<String>>());
      },
    );

    test(
      'returns Failure when setupNewUser pivots (Success with null value)',
      () async {
        // defensive guard if Firebase ever stops rejecting duplicate emails
        // and setupNewUser silently pivots to setupExistingUser
        when(
          () => mockAuthRepository.signUpWithEmailAndPassword(
            email: dto.email,
            password: dto.password,
            userName: dto.userName,
          ),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.getCurrentUserIdOrThrow(),
        ).thenReturn('user-id');

        when(
          () => mockPostAuthSetupService.setupNewUser(
            userId: 'user-id',
            email: dto.email,
            userName: dto.userName,
            authMethod: EventAuthMethod.email,
          ),
        ).thenAnswer((_) async => const Success<String?>(null));

        final result = await useCase.call(dto);

        expect(result, isA<Failure<String>>());
        final failure = result as Failure<String>;
        expect(
          failure.message,
          'Account already exists, please sign in instead',
        );
        expect(failure.errorCode, ApiErrorCode.userAlreadyExists);
      },
    );

    test(
      'propagates errorCode from setupNewUser Failure to the caller',
      () async {
        // Firebase signup succeeds but backend returns 409 on create, so
        // the use-case must forward the errorCode for the Bloc snackbar
        when(
          () => mockAuthRepository.signUpWithEmailAndPassword(
            email: dto.email,
            password: dto.password,
            userName: dto.userName,
          ),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.getCurrentUserIdOrThrow(),
        ).thenReturn('user-id');

        when(
          () => mockPostAuthSetupService.setupNewUser(
            userId: 'user-id',
            email: dto.email,
            userName: dto.userName,
            authMethod: EventAuthMethod.email,
          ),
        ).thenAnswer(
          (_) async => const Failure<String?>(
            'Setup failed',
            errorCode: ApiErrorCode.userAlreadyExists,
          ),
        );

        final result = await useCase.call(dto);

        expect(result, isA<Failure<String>>());
        expect(
          (result as Failure).errorCode,
          ApiErrorCode.userAlreadyExists,
        );
      },
    );

    test('returns Failure when an exception is thrown', () async {
      when(
        () => mockAuthRepository.signUpWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
          userName: any(named: 'userName'),
        ),
      ).thenThrow(Exception('Network error'));

      final result = await useCase.call(dto);

      expect(result, isA<Failure<String>>());
      expect(
        (result as Failure).message,
        'Failed to register user with email',
      );
    });
  });
}
