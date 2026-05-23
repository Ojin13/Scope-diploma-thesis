// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_bug_report_image_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadBugReportImageRequestDto _$UploadBugReportImageRequestDtoFromJson(
  Map<String, dynamic> json,
) => _UploadBugReportImageRequestDto(
  bugReportId: json['bugReportId'] as String,
  contentType: json['contentType'] as String,
);

Map<String, dynamic> _$UploadBugReportImageRequestDtoToJson(
  _UploadBugReportImageRequestDto instance,
) => <String, dynamic>{
  'bugReportId': instance.bugReportId,
  'contentType': instance.contentType,
};
