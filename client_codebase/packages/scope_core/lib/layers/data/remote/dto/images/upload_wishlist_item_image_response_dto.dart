import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_wishlist_item_image_response_dto.freezed.dart';
part 'upload_wishlist_item_image_response_dto.g.dart';

@freezed
abstract class UploadWishlistItemImageResponseDto
    with _$UploadWishlistItemImageResponseDto {
  const factory UploadWishlistItemImageResponseDto({
    // Use HTTP PUT with the Content-Type header.
    required String signedUrl,
    required String filename,
    required DateTime expiresAt,
    required int maxFileSizeBytes,
  }) = _UploadWishlistItemImageResponseDto;

  factory UploadWishlistItemImageResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$UploadWishlistItemImageResponseDtoFromJson(json);
}
