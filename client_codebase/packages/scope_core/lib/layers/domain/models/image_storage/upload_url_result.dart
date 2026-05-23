import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_url_result.freezed.dart';

@freezed
abstract class UploadUrlResult with _$UploadUrlResult {
  const factory UploadUrlResult({
    // Upload with HTTP PUT and the matching Content-Type header.
    required String signedUrl,
    required String filename,
    required DateTime expiresAt,
    required int maxFileSizeBytes,
  }) = _UploadUrlResult;
}
