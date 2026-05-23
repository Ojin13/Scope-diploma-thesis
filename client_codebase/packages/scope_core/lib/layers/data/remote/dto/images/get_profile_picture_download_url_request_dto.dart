import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_profile_picture_download_url_request_dto.freezed.dart';
part 'get_profile_picture_download_url_request_dto.g.dart';

// Server builds the full GCS path from userId plus filename.
@freezed
abstract class GetProfilePictureDownloadUrlRequestDto
    with _$GetProfilePictureDownloadUrlRequestDto {
  const factory GetProfilePictureDownloadUrlRequestDto({
    required String userId,
    required String filename,
  }) = _GetProfilePictureDownloadUrlRequestDto;

  factory GetProfilePictureDownloadUrlRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$GetProfilePictureDownloadUrlRequestDtoFromJson(json);
}
