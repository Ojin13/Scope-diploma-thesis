// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_wishlist_item_image_request_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UploadWishlistItemImageRequestDto _$UploadWishlistItemImageRequestDtoFromJson(
  Map<String, dynamic> json,
) => _UploadWishlistItemImageRequestDto(
  wishlistItemId: json['wishlistItemId'] as String,
  contentType: json['contentType'] as String,
);

Map<String, dynamic> _$UploadWishlistItemImageRequestDtoToJson(
  _UploadWishlistItemImageRequestDto instance,
) => <String, dynamic>{
  'wishlistItemId': instance.wishlistItemId,
  'contentType': instance.contentType,
};
