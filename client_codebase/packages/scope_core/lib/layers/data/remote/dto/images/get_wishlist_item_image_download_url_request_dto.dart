import 'package:freezed_annotation/freezed_annotation.dart';

part 'get_wishlist_item_image_download_url_request_dto.freezed.dart';
part 'get_wishlist_item_image_download_url_request_dto.g.dart';

// Server builds the full GCS path from userId plus filename.
@freezed
abstract class GetWishlistItemImageDownloadUrlRequestDto
    with _$GetWishlistItemImageDownloadUrlRequestDto {
  const factory GetWishlistItemImageDownloadUrlRequestDto({
    required String userId,
    required String filename,
  }) = _GetWishlistItemImageDownloadUrlRequestDto;

  factory GetWishlistItemImageDownloadUrlRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$GetWishlistItemImageDownloadUrlRequestDtoFromJson(json);
}
