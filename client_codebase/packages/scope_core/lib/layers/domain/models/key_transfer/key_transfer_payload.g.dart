// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'key_transfer_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KeyTransferPayload _$KeyTransferPayloadFromJson(Map<String, dynamic> json) =>
    _KeyTransferPayload(
      version: (json['v'] as num).toInt(),
      token: json['t'] as String,
      salt: json['s'] as String,
      encryptedKey: json['k'] as String,
    );

Map<String, dynamic> _$KeyTransferPayloadToJson(_KeyTransferPayload instance) =>
    <String, dynamic>{
      'v': instance.version,
      't': instance.token,
      's': instance.salt,
      'k': instance.encryptedKey,
    };
