import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockUserRepository mockUserRepository;
  late MockEncryptionService mockEncryptionService;
  late MockSecureStorageRepository mockSecureStorageRepository;
  late MockAnalyticsService mockAnalyticsService;
  late AnonRegisterUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockUserRepository = MockUserRepository();
    mockEncryptionService = MockEncryptionService();
    mockSecureStorageRepository = MockSecureStorageRepository();
    mockAnalyticsService = MockAnalyticsService();

    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});

    when(
      () => mockAnalyticsService.setUserId(any()),
    ).thenAnswer((_) async {});

    useCase = AnonRegisterUseCase(
      mockAuthRepository,
      mockUserRepository,
      mockEncryptionService,
      mockSecureStorageRepository,
      mockAnalyticsService,
    );
  });

  group('AnonRegisterUseCase', () {
    test(
      'returns Success with anonymous user when all steps succeed',
      () async {
        // Arrange
        when(
          () => mockAuthRepository.isSignedIn(),
        ).thenAnswer((_) async => const Success<bool>(false));

        when(
          () => mockAuthRepository.signInAnonymously(),
        ).thenAnswer((_) async => const Success<void>(null));

        when(
          () => mockAuthRepository.getCurrentUserIdOrThrow(),
        ).thenReturn('anon-user-id');

        when(
          () => mockEncryptionService.createAesKey(),
        ).thenAnswer((_) async => 'encryption-key');

        when(
          () => mockSecureStorageRepository.setEncryptionKey('encryption-key'),
        ).thenAnswer((_) async => const Success<bool>(true));

        when(
          () => mockSecureStorageRepository.setHmacKey('encryption-key'),
        ).thenAnswer((_) async => const Success<bool>(true));

        when(() => mockUserRepository.create(any())).thenAnswer(
          (_) async => Success(
            AppUser(
              id: 'anon-user-id',
              userName: 'Anonymous User',
              isAnonymous: true,
              email: '',
              isDeleted: false,
              goldAmount: 0,
              expAmount: 0,
            ),
          ),
        );

        // Act
        final result = await useCase.call(NoParams());

        // Assert
        expect(result, isA<Success<AppUser>>());
        final user = (result as Success<AppUser>).value;
        expect(user.id, 'anon-user-id');
        expect(user.userName, 'Anonymous User');
        expect(user.isAnonymous, true);
        expect(user.email, '');
        expect(user.goldAmount, 0);

        verify(() => mockAuthRepository.isSignedIn()).called(1);
        verify(() => mockAuthRepository.signInAnonymously()).called(1);
        verify(() => mockAuthRepository.getCurrentUserIdOrThrow()).called(1);
        verify(() => mockEncryptionService.createAesKey()).called(2);
        verify(
          () => mockSecureStorageRepository.setEncryptionKey('encryption-key'),
        ).called(1);
        verify(
          () => mockSecureStorageRepository.setHmacKey('encryption-key'),
        ).called(1);
        verify(() => mockUserRepository.create(any())).called(1);
      },
    );

    test('returns Failure when user is already signed in', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(true));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<AppUser>>());
      expect((result as Failure).message, 'A user is already registered');
      verifyNever(() => mockAuthRepository.signInAnonymously());
    });

    test('returns Failure when isSignedIn check fails', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Failure<bool>('Auth check failed'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<AppUser>>());
      expect((result as Failure).message, 'Auth check failed');
      verifyNever(() => mockAuthRepository.signInAnonymously());
    });

    test('returns Failure when signInAnonymously fails', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(false));

      when(
        () => mockAuthRepository.signInAnonymously(),
      ).thenAnswer((_) async => const Failure<void>('Anon sign-in failed'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<AppUser>>());
      verifyNever(() => mockAuthRepository.getCurrentUserIdOrThrow());
    });

    test('returns Failure and signs out when user creation fails', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenAnswer((_) async => const Success<bool>(false));

      when(
        () => mockAuthRepository.signInAnonymously(),
      ).thenAnswer((_) async => const Success<void>(null));

      when(
        () => mockAuthRepository.getCurrentUserIdOrThrow(),
      ).thenReturn('anon-user-id');

      when(
        () => mockEncryptionService.createAesKey(),
      ).thenAnswer((_) async => 'encryption-key');

      when(
        () => mockSecureStorageRepository.setEncryptionKey('encryption-key'),
      ).thenAnswer((_) async => const Success<bool>(true));

      when(
        () => mockSecureStorageRepository.setHmacKey('encryption-key'),
      ).thenAnswer((_) async => const Success<bool>(true));

      when(
        () => mockUserRepository.create(any()),
      ).thenAnswer((_) async => const Failure<AppUser>('DB error'));

      when(
        () => mockAuthRepository.firebaseSignOut(),
      ).thenAnswer((_) async => const Success<void>(null));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<AppUser>>());
      verify(() => mockAuthRepository.firebaseSignOut()).called(1);
    });

    test('returns Failure when an exception is thrown', () async {
      // Arrange
      when(
        () => mockAuthRepository.isSignedIn(),
      ).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<AppUser>>());
      expect((result as Failure).message, 'Failed to register anonymous user');
    });
  });
}
