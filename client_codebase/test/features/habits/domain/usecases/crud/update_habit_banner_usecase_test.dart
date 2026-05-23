import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_banner_usecase.dart';
import 'package:scope_core/layers/data/remote/dto/images/confirm_habit_banner_upload_response_dto.dart';
import 'package:scope_core/layers/domain/models/image_storage/upload_url_result.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/test_helpers.dart';

void main() {
  late UpdateHabitBannerUseCase usecase;
  late MockImageStorageRepository mockImageStorageRepository;
  late MockRemoteDbDataSource mockRemoteDbDataSource;
  late MockPremadeHabitRepository mockPremadeHabitRepository;

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(Uint8List(0));
  });

  setUp(() {
    mockImageStorageRepository = MockImageStorageRepository();
    mockRemoteDbDataSource = MockRemoteDbDataSource();
    mockPremadeHabitRepository = MockPremadeHabitRepository();

    usecase = UpdateHabitBannerUseCase(
      mockImageStorageRepository,
      mockRemoteDbDataSource,
      mockPremadeHabitRepository,
    );
  });

  group('UpdateHabitBannerUseCase', () {
    final imageData = Uint8List.fromList([1, 2, 3, 4, 5]);
    final dto = UpdateHabitBannerDto(
      premadeHabitId: 'premade-1',
      imageData: imageData,
      contentType: 'image/jpeg',
    );

    final uploadUrlResult = UploadUrlResult(
      signedUrl: 'https://storage.example.com/upload?token=abc',
      filename: 'banner_premade-1.jpg',
      expiresAt: DateTime(2025, 12, 31),
      maxFileSizeBytes: 5 * 1024 * 1024, // 5MB
    );

    test('returns Success when full flow succeeds', () async {
      // Arrange
      when(
        () => mockImageStorageRepository.getHabitBannerUploadUrl(any(), any()),
      ).thenAnswer((_) async => Success(uploadUrlResult));

      when(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      ).thenAnswer((_) async => const Success(null));

      when(
        () => mockRemoteDbDataSource.confirmHabitBannerUpload(any(), any()),
      ).thenAnswer(
        (_) async => const Success(
          ConfirmHabitBannerUploadResponseDto(
            success: true,
            filename: 'banner_premade-1.jpg',
          ),
        ),
      );

      when(
        () => mockPremadeHabitRepository.getById(any()),
      ).thenAnswer((_) async => const Failure('not found'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Success<void>>());
      verify(
        () => mockImageStorageRepository.getHabitBannerUploadUrl(
          'premade-1',
          'image/jpeg',
        ),
      ).called(1);
      verify(
        () => mockImageStorageRepository.uploadImage(
          uploadUrlResult.signedUrl,
          imageData,
          'image/jpeg',
        ),
      ).called(1);
      verify(
        () => mockRemoteDbDataSource.confirmHabitBannerUpload(
          'premade-1',
          'banner_premade-1.jpg',
        ),
      ).called(1);
    });

    test('returns Failure when getUploadUrl fails', () async {
      // Arrange
      when(
        () => mockImageStorageRepository.getHabitBannerUploadUrl(any(), any()),
      ).thenAnswer((_) async => const Failure('upload url error'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      verifyNever(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      );
    });

    test('returns Failure when file is too large', () async {
      // Arrange
      final smallMaxSizeResult = UploadUrlResult(
        signedUrl: 'https://storage.example.com/upload',
        filename: 'banner.jpg',
        expiresAt: DateTime(2025, 12, 31),
        maxFileSizeBytes: 2, // Only 2 bytes allowed
      );

      when(
        () => mockImageStorageRepository.getHabitBannerUploadUrl(any(), any()),
      ).thenAnswer((_) async => Success(smallMaxSizeResult));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      verifyNever(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      );
    });

    test('returns Failure when upload fails', () async {
      // Arrange
      when(
        () => mockImageStorageRepository.getHabitBannerUploadUrl(any(), any()),
      ).thenAnswer((_) async => Success(uploadUrlResult));

      when(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      ).thenAnswer((_) async => const Failure('upload failed'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      verifyNever(
        () => mockRemoteDbDataSource.confirmHabitBannerUpload(any(), any()),
      );
    });

    test('returns Failure when confirm fails', () async {
      // Arrange
      when(
        () => mockImageStorageRepository.getHabitBannerUploadUrl(any(), any()),
      ).thenAnswer((_) async => Success(uploadUrlResult));

      when(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      ).thenAnswer((_) async => const Success(null));

      when(
        () => mockRemoteDbDataSource.confirmHabitBannerUpload(any(), any()),
      ).thenAnswer((_) async => const Failure('confirm failed'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<void>>());
      expect(
        (result as Failure).message,
        'Upload succeeded but confirmation failed: confirm failed',
      );
    });

    test('returns Failure when unexpected exception occurs', () async {
      // Arrange
      when(
        () => mockImageStorageRepository.getHabitBannerUploadUrl(any(), any()),
      ).thenThrow(Exception('Unexpected'));

      // Act
      final result = await usecase(dto);

      // Assert
      expect(result, isA<Failure<void>>());
    });
  });
}
