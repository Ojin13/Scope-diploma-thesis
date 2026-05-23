import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/user_modification_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/update_current_user_usecase.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockUserRepository mockUserRepository;
  late UpdateCurrentUserUsecase useCase;

  setUpAll(initTestEnvironment);

  setUp(() {
    mockUserRepository = MockUserRepository();
    useCase = UpdateCurrentUserUsecase(mockUserRepository);
  });

  final existingUser = AppUser(
    id: 'user-id',
    userName: 'Old Name',
    isAnonymous: false,
    email: 'old@test.com',
    isDeleted: false,
    goldAmount: 10,
    expAmount: 0,
  );

  group('UpdateCurrentUserUsecase', () {
    test('returns Success when user is updated successfully', () async {
      // Arrange
      final dto = UserModificationDto(
        userName: 'New Name',
      );

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success<AppUser?>(existingUser));

      when(() => mockUserRepository.update(any())).thenAnswer(
        (_) async => Success(
          existingUser.copyWith(userName: 'New Name'),
        ),
      );

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Success<void>>());
      verify(() => mockUserRepository.getCurrentUser()).called(1);

      final captured = verify(
        () => mockUserRepository.update(captureAny()),
      ).captured;
      final updatedUser = captured.first as AppUser;
      expect(updatedUser.userName, 'New Name');
    });

    test('preserves original fields when DTO fields are null', () async {
      // Arrange
      final dto = UserModificationDto(userName: 'New Name');

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success<AppUser?>(existingUser));

      when(() => mockUserRepository.update(any())).thenAnswer(
        (_) async => Success(existingUser.copyWith(userName: 'New Name')),
      );

      // Act
      await useCase.call(dto);

      // Assert
      final captured = verify(
        () => mockUserRepository.update(captureAny()),
      ).captured;
      final updatedUser = captured.first as AppUser;
      expect(updatedUser.userName, 'New Name');
      expect(updatedUser.profilePictureFilename, isNull);
      expect(updatedUser.goldAmount, 10);
    });

    test('returns Failure when getCurrentUser fails', () async {
      // Arrange
      final dto = UserModificationDto(userName: 'New Name');

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Failure<AppUser?>('DB error'));

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      verifyNever(() => mockUserRepository.update(any()));
    });

    test('returns Failure when getCurrentUser returns null', () async {
      // Arrange
      final dto = UserModificationDto(userName: 'New Name');

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Success<AppUser?>(null));

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'No current user found');
      verifyNever(() => mockUserRepository.update(any()));
    });

    test('returns Failure when update fails', () async {
      // Arrange
      final dto = UserModificationDto(userName: 'New Name');

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success<AppUser?>(existingUser));

      when(
        () => mockUserRepository.update(any()),
      ).thenAnswer((_) async => const Failure<AppUser>('Update failed'));

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Failure<void>>());
    });

    test('returns Failure when an exception is thrown', () async {
      // Arrange
      final dto = UserModificationDto(userName: 'New Name');

      when(
        () => mockUserRepository.getCurrentUser(),
      ).thenThrow(Exception('Unexpected error'));

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      expect((result as Failure).message, 'Failed to update current user');
    });
  });
}
