import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_profile_picture_download_url_response_dto.freezed.dart';
part 'get_profile_picture_download_url_response_dto.g.dart';

@freezed
abstract class GetProfilePictureDownloadUrlResponseDto
    with _$GetProfilePictureDownloadUrlResponseDto {
  const factory GetProfilePictureDownloadUrlResponseDto({
    required String signedUrl,
    required DateTime expiresAt,
  }) = _GetProfilePictureDownloadUrlResponseDto;

  factory GetProfilePictureDownloadUrlResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$GetProfilePictureDownloadUrlResponseDtoFromJson(json);
}
