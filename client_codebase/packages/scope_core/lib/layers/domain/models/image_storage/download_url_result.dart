import 'package:freezed_annotation/freezed_annotation.dart';

part 'download_url_result.freezed.dart';

@freezed
abstract class DownloadUrlResult with _$DownloadUrlResult {
  const factory DownloadUrlResult({
    // Fetch with HTTP GET.
    required String signedUrl,
    required DateTime expiresAt,
  }) = _DownloadUrlResult;
}
