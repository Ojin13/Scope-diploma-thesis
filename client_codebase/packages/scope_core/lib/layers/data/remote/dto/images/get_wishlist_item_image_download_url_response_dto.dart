import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_wishlist_item_image_download_url_response_dto.freezed.dart';
part 'get_wishlist_item_image_download_url_response_dto.g.dart';

@freezed
abstract class GetWishlistItemImageDownloadUrlResponseDto
    with _$GetWishlistItemImageDownloadUrlResponseDto {
  const factory GetWishlistItemImageDownloadUrlResponseDto({
    required String signedUrl,
    required DateTime expiresAt,
  }) = _GetWishlistItemImageDownloadUrlResponseDto;

  factory GetWishlistItemImageDownloadUrlResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$GetWishlistItemImageDownloadUrlResponseDtoFromJson(json);
}
