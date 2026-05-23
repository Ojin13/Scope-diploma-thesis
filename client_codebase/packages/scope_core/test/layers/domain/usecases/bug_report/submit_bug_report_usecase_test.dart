import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/data/remote/dto/bug_report/submit_bug_report_request_dto.dart';
import 'package:scope_core/layers/data/remote/dto/bug_report/submit_bug_report_response_dto.dart';
import 'package:scope_core/layers/data/remote/dto/bug_report/upload_bug_report_image_response_dto.dart';
import 'package:scope_core/layers/domain/usecases/bug_report/dto/bug_report_screenshot.dart';
import 'package:scope_core/layers/domain/usecases/bug_report/dto/submit_bug_report_params.dart';
import 'package:scope_core/layers/domain/usecases/bug_report/submit_bug_report_usecase.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late MockRemoteDbDataSource mockRemoteDataSource;
  late MockImageStorageRepository mockImageStorageRepository;
  late SubmitBugReportUseCase useCase;

  final testImageData = Uint8List.fromList([1, 2, 3, 4]);
  const testContentType = 'image/jpeg';
  const testUploadUrlResponse = UploadBugReportImageResponseDto(
    signedUrl: 'https://storage.example.com/signed-url',
    filename: 'bug_screenshot_1.jpg',
    maxFileSizeBytes: 5 * 1024 * 1024,
  );
  const testBugReportResponse = SubmitBugReportResponseDto(
    bugReportId: 'br-123',
  );

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(Uint8List(0));
    registerFallbackValue(
      const SubmitBugReportRequestDto(
        bugReportId: '',
        contactEmail: '',
        description: '',
        logContent: '',
        appVersion: '',
        platform: '',
        osVersion: '',
        deviceModel: '',
      ),
    );
  });

  setUp(() {
    mockRemoteDataSource = MockRemoteDbDataSource();
    mockImageStorageRepository = MockImageStorageRepository();

    useCase = SubmitBugReportUseCase(
      mockRemoteDataSource,
      mockImageStorageRepository,
    );
  });

  SubmitBugReportParams createParams({
    List<BugReportScreenshot>? screenshots,
  }) {
    return SubmitBugReportParams(
      contactEmail: 'test@example.com',
      description: 'Something is broken',
      appVersion: '1.0.0+1',
      platform: 'ios',
      osVersion: '17.2',
      deviceModel: 'iPhone 15',
      screenshots: screenshots ?? [],
    );
  }

  group('SubmitBugReportUseCase', () {
    test(
      'returns Success with bug report ID when submitted without screenshots',
      () async {
        when(
          () => mockRemoteDataSource.submitBugReport(any()),
        ).thenAnswer((_) async => const Success(testBugReportResponse));

        final result = await useCase.call(createParams());

        expect(result, isA<Success<String>>());
        expect((result as Success<String>).value, 'br-123');
        verify(() => mockRemoteDataSource.submitBugReport(any())).called(1);
        verifyNever(
          () => mockRemoteDataSource.getBugReportImageUploadUrl(any(), any()),
        );
      },
    );

    test('uploads screenshots then submits bug report', () async {
      final screenshots = [
        BugReportScreenshot(
          imageData: testImageData,
          contentType: testContentType,
        ),
      ];

      when(
        () => mockRemoteDataSource.getBugReportImageUploadUrl(any(), any()),
      ).thenAnswer((_) async => const Success(testUploadUrlResponse));
      when(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockRemoteDataSource.submitBugReport(any()),
      ).thenAnswer((_) async => const Success(testBugReportResponse));

      final result = await useCase.call(
        createParams(screenshots: screenshots),
      );

      expect(result, isA<Success<String>>());

      verify(
        () => mockRemoteDataSource.getBugReportImageUploadUrl(
          any(),
          testContentType,
        ),
      ).called(1);
      verify(
        () => mockImageStorageRepository.uploadImage(
          testUploadUrlResponse.signedUrl,
          testImageData,
          testContentType,
        ),
      ).called(1);
      verify(() => mockRemoteDataSource.submitBugReport(any())).called(1);
    });

    test('returns Failure when getting upload URL fails', () async {
      final screenshots = [
        BugReportScreenshot(
          imageData: testImageData,
          contentType: testContentType,
        ),
      ];

      when(
        () => mockRemoteDataSource.getBugReportImageUploadUrl(any(), any()),
      ).thenAnswer((_) async => const Failure('URL generation failed'));

      final result = await useCase.call(
        createParams(screenshots: screenshots),
      );

      expect(result, isA<Failure<String>>());
      verifyNever(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      );
      verifyNever(() => mockRemoteDataSource.submitBugReport(any()));
    });

    test('returns Failure when screenshot exceeds max file size', () async {
      final largeImageData = Uint8List(5 * 1024 * 1024 + 1);
      final screenshots = [
        BugReportScreenshot(
          imageData: largeImageData,
          contentType: testContentType,
        ),
      ];

      when(
        () => mockRemoteDataSource.getBugReportImageUploadUrl(any(), any()),
      ).thenAnswer((_) async => const Success(testUploadUrlResponse));

      final result = await useCase.call(
        createParams(screenshots: screenshots),
      );

      expect(result, isA<Failure<String>>());
      verifyNever(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      );
    });

    test('returns Failure when image upload to GCS fails', () async {
      final screenshots = [
        BugReportScreenshot(
          imageData: testImageData,
          contentType: testContentType,
        ),
      ];

      when(
        () => mockRemoteDataSource.getBugReportImageUploadUrl(any(), any()),
      ).thenAnswer((_) async => const Success(testUploadUrlResponse));
      when(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      ).thenAnswer((_) async => const Failure('GCS upload failed'));

      final result = await useCase.call(
        createParams(screenshots: screenshots),
      );

      expect(result, isA<Failure<String>>());
      verifyNever(() => mockRemoteDataSource.submitBugReport(any()));
    });

    test('returns Failure when final submission fails', () async {
      when(
        () => mockRemoteDataSource.submitBugReport(any()),
      ).thenAnswer((_) async => const Failure('Server error'));

      final result = await useCase.call(createParams());

      expect(result, isA<Failure<String>>());
      expect((result as Failure<String>).message, 'Server error');
    });

    test('returns Failure when unexpected exception is thrown', () async {
      when(
        () => mockRemoteDataSource.submitBugReport(any()),
      ).thenThrow(Exception('Network error'));

      final result = await useCase.call(createParams());

      expect(result, isA<Failure<String>>());
      expect(
        (result as Failure<String>).message,
        'Failed to submit bug report',
      );
    });

    test('limits screenshots to 3 even if more are provided', () async {
      final screenshots = List.generate(
        5,
        (_) => BugReportScreenshot(
          imageData: testImageData,
          contentType: testContentType,
        ),
      );

      when(
        () => mockRemoteDataSource.getBugReportImageUploadUrl(any(), any()),
      ).thenAnswer((_) async => const Success(testUploadUrlResponse));
      when(
        () => mockImageStorageRepository.uploadImage(any(), any(), any()),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockRemoteDataSource.submitBugReport(any()),
      ).thenAnswer((_) async => const Success(testBugReportResponse));

      final result = await useCase.call(
        createParams(screenshots: screenshots),
      );

      expect(result, isA<Success<String>>());
      verify(
        () => mockRemoteDataSource.getBugReportImageUploadUrl(any(), any()),
      ).called(3);
    });
  });
}
