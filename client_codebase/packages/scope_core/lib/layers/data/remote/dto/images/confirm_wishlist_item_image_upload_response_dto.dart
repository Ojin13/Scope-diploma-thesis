import 'package:freezed_annotation/freezed_annotation.dart';

part 'confirm_wishlist_item_image_upload_response_dto.freezed.dart';
part 'confirm_wishlist_item_image_upload_response_dto.g.dart';

@freezed
abstract class ConfirmWishlistItemImageUploadResponseDto
    with _$ConfirmWishlistItemImageUploadResponseDto {
  const factory ConfirmWishlistItemImageUploadResponseDto({
    required bool success,
    required String filename,
  }) = _ConfirmWishlistItemImageUploadResponseDto;

  factory ConfirmWishlistItemImageUploadResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$ConfirmWishlistItemImageUploadResponseDtoFromJson(json);
}
