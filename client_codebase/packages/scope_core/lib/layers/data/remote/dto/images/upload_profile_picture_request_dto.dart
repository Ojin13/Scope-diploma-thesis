import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_profile_picture_request_dto.freezed.dart';
part 'upload_profile_picture_request_dto.g.dart';

@freezed
abstract class UploadProfilePictureRequestDto
    with _$UploadProfilePictureRequestDto {
  const factory UploadProfilePictureRequestDto({
    // MIME type of the image, e.g. image/jpeg or image/png.
    required String contentType,
  }) = _UploadProfilePictureRequestDto;

  factory UploadProfilePictureRequestDto.fromJson(Map<String, Object?> json) =>
      _$UploadProfilePictureRequestDtoFromJson(json);
}
