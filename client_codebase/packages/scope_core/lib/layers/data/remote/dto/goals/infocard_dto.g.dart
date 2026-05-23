// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'infocard_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InfocardDto _$InfocardDtoFromJson(Map<String, dynamic> json) => _InfocardDto(
  id: json['id'] as String,
  name: json['name'] as String,
  content: json['content'] as String,
  isRead: json['isRead'] as bool,
  timePeriodId: json['timePeriodId'] as String,
  goalId: json['goalId'] as String,
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  isDeleted: json['isDeleted'] as bool,
  imagePath: json['imagePath'] as String?,
  sortOrder: (json['sortOrder'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$InfocardDtoToJson(_InfocardDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'content': instance.content,
      'isRead': instance.isRead,
      'timePeriodId': instance.timePeriodId,
      'goalId': instance.goalId,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'isDeleted': instance.isDeleted,
      'imagePath': instance.imagePath,
      'sortOrder': instance.sortOrder,
    };
