// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_bug_report_image_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadBugReportImageResponseDto _$UploadBugReportImageResponseDtoFromJson(
  Map<String, dynamic> json,
) => _UploadBugReportImageResponseDto(
  signedUrl: json['signedUrl'] as String,
  filename: json['filename'] as String,
  maxFileSizeBytes: (json['maxFileSizeBytes'] as num).toInt(),
);

Map<String, dynamic> _$UploadBugReportImageResponseDtoToJson(
  _UploadBugReportImageResponseDto instance,
) => <String, dynamic>{
  'signedUrl': instance.signedUrl,
  'filename': instance.filename,
  'maxFileSizeBytes': instance.maxFileSizeBytes,
};
