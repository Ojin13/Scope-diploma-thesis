// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_wishlist_item_image_download_url_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GetWishlistItemImageDownloadUrlResponseDto
_$GetWishlistItemImageDownloadUrlResponseDtoFromJson(
  Map<String, dynamic> json,
) => _GetWishlistItemImageDownloadUrlResponseDto(
  signedUrl: json['signedUrl'] as String,
  expiresAt: DateTime.parse(json['expiresAt'] as String),
);

Map<String, dynamic> _$GetWishlistItemImageDownloadUrlResponseDtoToJson(
  _GetWishlistItemImageDownloadUrlResponseDto instance,
) => <String, dynamic>{
  'signedUrl': instance.signedUrl,
  'expiresAt': instance.expiresAt.toIso8601String(),
};
