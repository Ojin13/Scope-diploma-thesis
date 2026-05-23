import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/dto/bug_report/submit_bug_report_request_dto.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/layers/domain/usecases/bug_report/dto/submit_bug_report_params.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/api_error_code.dart';
import 'package:scope_core/utils/result.dart';
import 'package:scope_core/utils/uuid_util.dart';

// Uploads screenshots to GCS via signed URLs, then submits the report
// with recent logs attached.
@injectable
class SubmitBugReportUseCase implements UseCase<String, SubmitBugReportParams> {
  SubmitBugReportUseCase(
    this._remoteDataSource,
    this._imageStorageRepository,
  );

  final RemoteDbDataSource _remoteDataSource;
  final ImageStorageRepository _imageStorageRepository;

  static const _maxScreenshots = 3;

  @override
  Future<Result<String>> call(SubmitBugReportParams params) async {
    LoggerService.logDebug(
      'SubmitBugReportUseCase: submitting bug report '
      'screenshots=${params.screenshots.length} platform=${params.platform}',
    );
    try {
      // All uploads for this report go under the same id.
      final bugReportId = 'br-${createUuid()}';

      final recentLogs = await LoggerService.getRecentLogs();
      final logContent = recentLogs.isEmpty
          ? '(no logs available)'
          : recentLogs;

      // Sequential uploads so the first failure stops the rest.
      final screenshotFilenames = <String>[];
      final screenshotsToUpload = params.screenshots.take(_maxScreenshots);

      for (final screenshot in screenshotsToUpload) {
        final uploadUrlResult = await _remoteDataSource
            .getBugReportImageUploadUrl(bugReportId, screenshot.contentType);

        switch (uploadUrlResult) {
          case Failure(:final message):
            LoggerService.logError(
              'Failed to get bug report image upload URL',
              message,
            );
            return Failure(message);
          case Success(:final value):
            if (screenshot.imageData.length > value.maxFileSizeBytes) {
              LoggerService.logError(
                'Bug report screenshot exceeds max file size: '
                '${screenshot.imageData.length} > ${value.maxFileSizeBytes}',
              );
              return const Failure(
                'Screenshot exceeds maximum allowed file size',
                errorCode: ApiErrorCode.fileTooLarge,
              );
            }

            final uploadResult = await _imageStorageRepository.uploadImage(
              value.signedUrl,
              screenshot.imageData,
              screenshot.contentType,
            );

            switch (uploadResult) {
              case Failure(:final message):
                LoggerService.logError(
                  'Failed to upload bug report screenshot',
                  message,
                );
                return Failure(message);
              case Success():
                screenshotFilenames.add(value.filename);
            }
        }
      }

      final request = SubmitBugReportRequestDto(
        bugReportId: bugReportId,
        contactEmail: params.contactEmail,
        description: params.description,
        logContent: logContent,
        appVersion: params.appVersion,
        platform: params.platform,
        osVersion: params.osVersion,
        deviceModel: params.deviceModel,
        screenshotFilenames: screenshotFilenames,
      );

      final submitResult = await _remoteDataSource.submitBugReport(request);

      switch (submitResult) {
        case Success(:final value):
          return Success(value.bugReportId);
        case Failure(:final message):
          LoggerService.logError('Failed to submit bug report: $message');
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to submit bug report';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
