// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_bug_report_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitBugReportRequestDto _$SubmitBugReportRequestDtoFromJson(
  Map<String, dynamic> json,
) => _SubmitBugReportRequestDto(
  bugReportId: json['bugReportId'] as String,
  contactEmail: json['contactEmail'] as String,
  description: json['description'] as String,
  logContent: json['logContent'] as String,
  appVersion: json['appVersion'] as String,
  platform: json['platform'] as String,
  osVersion: json['osVersion'] as String,
  deviceModel: json['deviceModel'] as String,
  screenshotFilenames:
      (json['screenshotFilenames'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
);

Map<String, dynamic> _$SubmitBugReportRequestDtoToJson(
  _SubmitBugReportRequestDto instance,
) => <String, dynamic>{
  'bugReportId': instance.bugReportId,
  'contactEmail': instance.contactEmail,
  'description': instance.description,
  'logContent': instance.logContent,
  'appVersion': instance.appVersion,
  'platform': instance.platform,
  'osVersion': instance.osVersion,
  'deviceModel': instance.deviceModel,
  'screenshotFilenames': instance.screenshotFilenames,
};
