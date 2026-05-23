// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_wishlist_item_image_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadWishlistItemImageResponseDto
_$UploadWishlistItemImageResponseDtoFromJson(Map<String, dynamic> json) =>
    _UploadWishlistItemImageResponseDto(
      signedUrl: json['signedUrl'] as String,
      filename: json['filename'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      maxFileSizeBytes: (json['maxFileSizeBytes'] as num).toInt(),
    );

Map<String, dynamic> _$UploadWishlistItemImageResponseDtoToJson(
  _UploadWishlistItemImageResponseDto instance,
) => <String, dynamic>{
  'signedUrl': instance.signedUrl,
  'filename': instance.filename,
  'expiresAt': instance.expiresAt.toIso8601String(),
  'maxFileSizeBytes': instance.maxFileSizeBytes,
};
