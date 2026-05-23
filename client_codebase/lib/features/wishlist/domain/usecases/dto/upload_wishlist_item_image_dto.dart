import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_wishlist_item_image_dto.freezed.dart';

@freezed
abstract class UploadWishlistItemImageDto with _$UploadWishlistItemImageDto {
  const factory UploadWishlistItemImageDto({
    required Uint8List imageData,
    required String contentType,
    required String wishlistItemId,
  }) = _UploadWishlistItemImageDto;
}
