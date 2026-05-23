import 'package:json_annotation/json_annotation.dart';

part 'confirm_profile_picture_upload_request_dto.g.dart';

@JsonSerializable()
class ConfirmProfilePictureUploadRequestDto {
  const ConfirmProfilePictureUploadRequestDto({required this.filename});

  factory ConfirmProfilePictureUploadRequestDto.fromJson(
    Map<String, dynamic> json,
  ) => _$ConfirmProfilePictureUploadRequestDtoFromJson(json);
  final String filename;

  Map<String, dynamic> toJson() =>
      _$ConfirmProfilePictureUploadRequestDtoToJson(this);
}
