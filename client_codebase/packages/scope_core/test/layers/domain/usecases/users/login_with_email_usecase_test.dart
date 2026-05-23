import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/users/login_with_email_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockPostAuthSetupService mockPostAuthSetupService;
  late LoginWithEmailUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockPostAuthSetupService = MockPostAuthSetupService();

    useCase = LoginWithEmailUseCase(
      mockAuthRepository,
      mockPostAuthSetupService,
    );
  });

  final dto = LoginDto(email: 'test@test.com', password: 'password123');

  group('LoginWithEmailUseCase', () {
    test('returns Success when all steps succeed', () async {
      when(
        () => mockAuthRepository.signInWithEmailAndPassword(
          email: dto.email,
          password: dto.password,
        ),
      ).thenAnswer((_) async => const Success<void>(null));

      when(
        () => mockAuthRepository.getCurrentUserIdOrThrow(),
      ).thenReturn('user-id');

      when(
        () => mockPostAuthSetupService.setupExistingUser(
          userId: 'user-id',
          authMethod: EventAuthMethod.email,
        ),
      ).thenAnswer((_) async => const Success<void>(null));

      final result = await useCase.call(dto);

      expect(result, isA<Success<void>>());
      verify(
        () => mockAuthRepository.signInWithEmailAndPassword(
          email: dto.email,
          password: dto.password,
        ),
      ).called(1);
      verify(
        () => mockPostAuthSetupService.setupExistingUser(
          userId: 'user-id',
          authMethod: EventAuthMethod.email,
        ),
      ).called(1);
    });

    test('returns Failure when auth sign in fails', () async {
      when(
        () => mockAuthRepository.signInWithEmailAndPassword(
          email: dto.email,
          password: dto.password,
        ),
      ).thenAnswer((_) async => const Failure<void>('Invalid credentials'));

      final result = await useCase.call(dto);

      expect(result, isA<Failure<void>>());
      verifyNever(() => mockAuthRepository.getCurrentUserIdOrThrow());
      verifyNever(
        () => mockPostAuthSetupService.setupExistingUser(
          userId: any(named: 'userId'),
          authMethod: any(named: 'authMethod'),
        ),
      );
    });

    test(
      'propagates errorCode from signIn Failure so the Bloc can differentiate',
      () async {
        when(
          () => mockAuthRepository.signInWithEmailAndPassword(
            email: dto.email,
            password: dto.password,
          ),
        ).thenAnswer(
          (_) async => const Failure<void>(
            'Invalid credentials provided',
            errorCode: ApiErrorCode.invalidCredentials,
          ),
        );

        final result = await useCase.call(dto);

        expect(result, isA<Failure<void>>());
        expect(
          (result as Failure).errorCode,
          ApiErrorCode.invalidCredentials,
        );
      },
    );

    test('returns Failure when post-auth setup fails', () async {
      when(
        () => mockAuthRepository.signInWithEmailAndPassword(
          email: dto.email,
          password: dto.password,
        ),
      ).thenAnswer((_) async => const Success<void>(null));

      when(
        () => mockAuthRepository.getCurrentUserIdOrThrow(),
      ).thenReturn('user-id');

      when(
        () => mockPostAuthSetupService.setupExistingUser(
          userId: 'user-id',
          authMethod: EventAuthMethod.email,
        ),
      ).thenAnswer(
        (_) async => const Failure<void>('User not found on server'),
      );

      final result = await useCase.call(dto);

      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'User not found on server');
    });

    test('returns Failure when an exception is thrown', () async {
      when(
        () => mockAuthRepository.signInWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(Exception('Network error'));

      final result = await useCase.call(dto);

      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'Failed to login user with email');
    });
  });
}
