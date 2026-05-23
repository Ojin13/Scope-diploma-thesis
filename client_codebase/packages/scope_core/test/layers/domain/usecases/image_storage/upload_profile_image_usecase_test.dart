import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/data/remote/dto/images/confirm_profile_picture_upload_response_dto.dart';
import 'package:scope_core/layers/domain/models/image_storage/upload_url_result.dart';
import 'package:scope_core/layers/domain/usecases/image_storage/dto/upload_profile_image_dto.dart';
import 'package:scope_core/layers/domain/usecases/image_storage/upload_profile_image_usecase.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockImageStorageRepository mockImageStorageRepository;
  late MockRemoteDbDataSource mockRemoteDataSource;
  late UploadProfileImageUseCase useCase;

  final testImageData = Uint8List.fromList([1, 2, 3, 4]);
  const testContentType = 'image/jpeg';
  final testUploadUrlResult = UploadUrlResult(
    signedUrl: 'https://storage.example.com/signed-url',
    filename: 'profile_123.jpg',
    expiresAt: DateTime(2025, 12, 31),
    maxFileSizeBytes: 5 * 1024 * 1024,
  );

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(Uint8List(0));
  });

  setUp(() {
    mockImageStorageRepository = MockImageStorageRepository();
    mockRemoteDataSource = MockRemoteDbDataSource();
    final mockAuthRepository = MockAuthRepository();
    when(mockAuthRepository.isCurrentUserAnonymous).thenReturn(false);
    useCase = UploadProfileImageUseCase(
      mockImageStorageRepository,
      mockRemoteDataSource,
      mockAuthRepository,
    );
  });

  UploadProfileImageDto createDto({Uint8List? imageData}) {
    return UploadProfileImageDto(
      imageData: imageData ?? testImageData,
      contentType: testContentType,
    );
  }

  group('UploadProfileImageUseCase', () {
    test('returns Success with filename when full flow succeeds', () async {
      // Arrange
      final dto = createDto();
      when(
        () => mockImageStorageRepository.getProfilePictureUploadUrl(any()),
      ).thenAnswer((_) async => Success(testUploadUrlResult));
      when(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockRemoteDataSource.confirmProfilePictureUpload(any()),
      ).thenAnswer(
        (_) async => const Success(
          ConfirmProfilePictureUploadResponseDto(
            success: true,
            filename: 'profile_123.jpg',
          ),
        ),
      );

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Success<String>>());
      expect((result as Success<String>).value, 'profile_123.jpg');

      verify(
        () => mockImageStorageRepository.getProfilePictureUploadUrl(
          testContentType,
        ),
      ).called(1);
      verify(
        () => mockImageStorageRepository.uploadImage(
          testUploadUrlResult.signedUrl,
          testImageData,
          testContentType,
        ),
      ).called(1);
      verify(
        () => mockRemoteDataSource.confirmProfilePictureUpload(
          testUploadUrlResult.filename,
        ),
      ).called(1);
    });

    test('returns Failure when getProfilePictureUploadUrl fails', () async {
      // Arrange
      final dto = createDto();
      when(
        () => mockImageStorageRepository.getProfilePictureUploadUrl(any()),
      ).thenAnswer((_) async => const Failure('Failed to get upload URL'));

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Failure<String>>());
      expect((result as Failure<String>).message, 'Failed to get upload URL');

      verifyNever(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      );
      verifyNever(
        () => mockRemoteDataSource.confirmProfilePictureUpload(any()),
      );
    });

    test(
      'returns Failure with FILE_TOO_LARGE when image exceeds max size',
      () async {
        // Arrange
        final largeImageData = Uint8List(5 * 1024 * 1024 + 1);
        final dto = createDto(imageData: largeImageData);
        when(
          () => mockImageStorageRepository.getProfilePictureUploadUrl(any()),
        ).thenAnswer((_) async => Success(testUploadUrlResult));

        // Act
        final result = await useCase.call(dto);

        // Assert
        expect(result, isA<Failure<String>>());
        final failure = result as Failure<String>;
        expect(failure.message, 'Image size exceeds maximum allowed (5MB)');
        expect(failure.errorCode, ApiErrorCode.fileTooLarge);

        verifyNever(
          () => mockImageStorageRepository.uploadImage(any(), any(), any()),
        );
        verifyNever(
          () => mockRemoteDataSource.confirmProfilePictureUpload(any()),
        );
      },
    );

    test('returns Failure when uploadImage fails', () async {
      // Arrange
      final dto = createDto();
      when(
        () => mockImageStorageRepository.getProfilePictureUploadUrl(any()),
      ).thenAnswer((_) async => Success(testUploadUrlResult));
      when(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      ).thenAnswer((_) async => const Failure('Upload failed'));

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Failure<String>>());
      expect((result as Failure<String>).message, 'Upload failed');

      verifyNever(
        () => mockRemoteDataSource.confirmProfilePictureUpload(any()),
      );
    });

    test(
      'returns Failure with special message when confirmProfilePictureUpload fails',
      () async {
        // Arrange
        final dto = createDto();
        when(
          () => mockImageStorageRepository.getProfilePictureUploadUrl(any()),
        ).thenAnswer((_) async => Success(testUploadUrlResult));
        when(
          () => mockImageStorageRepository.uploadImage(any(), any(), any()),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockRemoteDataSource.confirmProfilePictureUpload(any()),
        ).thenAnswer((_) async => const Failure('Confirmation error'));

        // Act
        final result = await useCase.call(dto);

        // Assert
        expect(result, isA<Failure<String>>());
        expect(
          (result as Failure<String>).message,
          'Upload succeeded but confirmation failed: Confirmation error',
        );
      },
    );

    test('returns Failure when an unexpected exception is thrown', () async {
      // Arrange
      final dto = createDto();
      when(
        () => mockImageStorageRepository.getProfilePictureUploadUrl(any()),
      ).thenThrow(Exception('Unexpected network error'));

      // Act
      final result = await useCase.call(dto);

      // Assert
      expect(result, isA<Failure<String>>());
      expect(
        (result as Failure<String>).message,
        'Failed to upload profile image',
      );
    });
  });
}
