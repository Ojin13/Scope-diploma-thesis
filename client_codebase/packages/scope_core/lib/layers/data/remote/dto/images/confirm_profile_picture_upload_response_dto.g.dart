// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'confirm_profile_picture_upload_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConfirmProfilePictureUploadResponseDto
_$ConfirmProfilePictureUploadResponseDtoFromJson(Map<String, dynamic> json) =>
    ConfirmProfilePictureUploadResponseDto(
      success: json['success'] as bool,
      filename: json['filename'] as String,
    );

Map<String, dynamic> _$ConfirmProfilePictureUploadResponseDtoToJson(
  ConfirmProfilePictureUploadResponseDto instance,
) => <String, dynamic>{
  'success': instance.success,
  'filename': instance.filename,
};
