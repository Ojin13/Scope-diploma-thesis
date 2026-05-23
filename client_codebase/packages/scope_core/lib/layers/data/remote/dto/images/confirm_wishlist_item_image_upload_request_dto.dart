import 'package:freezed_annotation/freezed_annotation.dart';

part 'confirm_wishlist_item_image_upload_request_dto.freezed.dart';
part 'confirm_wishlist_item_image_upload_request_dto.g.dart';

@freezed
abstract class ConfirmWishlistItemImageUploadRequestDto
    with _$ConfirmWishlistItemImageUploadRequestDto {
  const factory ConfirmWishlistItemImageUploadRequestDto({
    required String wishlistItemId,
    required String filename,
  }) = _ConfirmWishlistItemImageUploadRequestDto;

  factory ConfirmWishlistItemImageUploadRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$ConfirmWishlistItemImageUploadRequestDtoFromJson(json);
}
