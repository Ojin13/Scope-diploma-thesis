// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'whats_new_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WhatsNewResponseDto _$WhatsNewResponseDtoFromJson(Map<String, dynamic> json) =>
    _WhatsNewResponseDto(
      items: (json['items'] as List<dynamic>)
          .map((e) => WhatsNewItemDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WhatsNewResponseDtoToJson(
  _WhatsNewResponseDto instance,
) => <String, dynamic>{'items': instance.items};
