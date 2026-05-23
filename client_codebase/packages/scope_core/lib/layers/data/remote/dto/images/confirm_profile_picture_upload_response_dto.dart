import 'package:json_annotation/json_annotation.dart';

part 'confirm_profile_picture_upload_response_dto.g.dart';

@JsonSerializable()
class ConfirmProfilePictureUploadResponseDto {
  const ConfirmProfilePictureUploadResponseDto({
    required this.success,
    required this.filename,
  });

  factory ConfirmProfilePictureUploadResponseDto.fromJson(
    Map<String, dynamic> json,
  ) => _$ConfirmProfilePictureUploadResponseDtoFromJson(json);
  final bool success;
  final String filename;

  Map<String, dynamic> toJson() =>
      _$ConfirmProfilePictureUploadResponseDtoToJson(this);
}
