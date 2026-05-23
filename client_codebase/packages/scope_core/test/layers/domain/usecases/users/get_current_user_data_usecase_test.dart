import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockUserRepository mockUserRepository;
  late GetCurrentUserDataUseCase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockUserRepository = MockUserRepository();
    useCase = GetCurrentUserDataUseCase(mockUserRepository, mockAuthRepository);
  });

  final testUser = AppUser(
    id: 'user-id',
    userName: 'Test User',
    isAnonymous: false,
    email: 'test@test.com',
    isDeleted: false,
    goldAmount: 0,
    expAmount: 0,
  );

  group('GetCurrentUserDataUseCase', () {
    test('returns Success with stream that emits matching user', () async {
      // Arrange
      when(
        () => mockAuthRepository.authStateChanges,
      ).thenAnswer((_) => Stream<String?>.value('user-id'));

      when(
        () => mockUserRepository.getStream(),
      ).thenAnswer((_) => Success(Stream.value([testUser])));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Success<Stream<AppUser?>>>());
      final stream = (result as Success<Stream<AppUser?>>).value;
      final emittedUser = await stream.first;
      expect(emittedUser, isNotNull);
      expect(emittedUser!.id, 'user-id');
      expect(emittedUser.userName, 'Test User');
    });

    test(
      'returns Success with stream that emits null when no auth user',
      () async {
        // Arrange
        when(
          () => mockAuthRepository.authStateChanges,
        ).thenAnswer((_) => Stream<String?>.value(null));

        when(
          () => mockUserRepository.getStream(),
        ).thenAnswer((_) => Success(Stream.value([testUser])));

        // Act
        final result = await useCase.call(NoParams());

        // Assert
        expect(result, isA<Success<Stream<AppUser?>>>());
        final stream = (result as Success<Stream<AppUser?>>).value;
        final emittedUser = await stream.first;
        expect(emittedUser, isNull);
      },
    );

    test(
      'returns Success with stream that emits null when user not in list',
      () async {
        // Arrange
        when(
          () => mockAuthRepository.authStateChanges,
        ).thenAnswer((_) => Stream<String?>.value('different-user-id'));

        when(
          () => mockUserRepository.getStream(),
        ).thenAnswer((_) => Success(Stream.value([testUser])));

        // Act
        final result = await useCase.call(NoParams());

        // Assert
        expect(result, isA<Success<Stream<AppUser?>>>());
        final stream = (result as Success<Stream<AppUser?>>).value;
        final emittedUser = await stream.first;
        expect(emittedUser, isNull);
      },
    );

    test('uses empty stream when getStream returns Failure', () async {
      // Arrange
      when(
        () => mockAuthRepository.authStateChanges,
      ).thenAnswer((_) => Stream<String?>.value('user-id'));

      when(
        () => mockUserRepository.getStream(),
      ).thenAnswer((_) => const Failure<Stream<List<AppUser>>>('DB error'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Success<Stream<AppUser?>>>());
      final stream = (result as Success<Stream<AppUser?>>).value;
      final emittedUser = await stream.first;
      expect(emittedUser, isNull);
    });

    test('returns Failure when an exception is thrown', () async {
      // Arrange
      when(
        () => mockAuthRepository.authStateChanges,
      ).thenThrow(Exception('Stream error'));

      // Act
      final result = await useCase.call(NoParams());

      // Assert
      expect(result, isA<Failure<Stream<AppUser?>>>());
      expect(
        (result as Failure).message,
        'Failed to create current user data stream',
      );
    });
  });
}
