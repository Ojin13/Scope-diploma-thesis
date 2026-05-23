// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'time_period_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TimePeriodDto _$TimePeriodDtoFromJson(Map<String, dynamic> json) =>
    _TimePeriodDto(
      id: json['id'] as String,
      timeValue: DateTime.parse(json['timeValue'] as String),
      timePeriodType: $enumDecode(
        _$TimePeriodTypeEnumMap,
        json['timePeriodType'],
      ),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      isDeleted: json['isDeleted'] as bool,
    );

Map<String, dynamic> _$TimePeriodDtoToJson(_TimePeriodDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'timeValue': instance.timeValue.toIso8601String(),
      'timePeriodType': _$TimePeriodTypeEnumMap[instance.timePeriodType]!,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
    };

const _$TimePeriodTypeEnumMap = {
  TimePeriodType.day: 'day',
  TimePeriodType.week: 'week',
  TimePeriodType.month: 'month',
  TimePeriodType.year: 'year',
};
