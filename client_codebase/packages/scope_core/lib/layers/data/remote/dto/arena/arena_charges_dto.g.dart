// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'arena_charges_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ArenaChargesDto _$ArenaChargesDtoFromJson(Map<String, dynamic> json) =>
    _ArenaChargesDto(
      free: (json['free'] as num).toInt(),
      purchased: (json['purchased'] as num).toInt(),
      used: (json['used'] as num).toInt(),
      available: (json['available'] as num).toInt(),
      hasJournalEntryToday: json['hasJournalEntryToday'] as bool,
    );

Map<String, dynamic> _$ArenaChargesDtoToJson(_ArenaChargesDto instance) =>
    <String, dynamic>{
      'free': instance.free,
      'purchased': instance.purchased,
      'used': instance.used,
      'available': instance.available,
      'hasJournalEntryToday': instance.hasJournalEntryToday,
    };
