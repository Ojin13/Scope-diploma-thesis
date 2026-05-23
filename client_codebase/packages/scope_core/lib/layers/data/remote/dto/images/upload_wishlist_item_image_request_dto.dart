import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_wishlist_item_image_request_dto.freezed.dart';
part 'upload_wishlist_item_image_request_dto.g.dart';

@freezed
abstract class UploadWishlistItemImageRequestDto
    with _$UploadWishlistItemImageRequestDto {
  const factory UploadWishlistItemImageRequestDto({
    required String wishlistItemId,
    // MIME type of the image, e.g. image/jpeg or image/png.
    required String contentType,
  }) = _UploadWishlistItemImageRequestDto;

  factory UploadWishlistItemImageRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$UploadWishlistItemImageRequestDtoFromJson(json);
}
