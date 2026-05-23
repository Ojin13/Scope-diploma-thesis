import 'package:freezed_annotation/freezed_annotation.dart';

part 'image_key.freezed.dart';

enum ImageType { profilePicture, habitBanner, wishlistItem }

@freezed
abstract class ImageKey with _$ImageKey {
  const factory ImageKey({
    required ImageType type,
    required String id,
    required String filename,
  }) = _ImageKey;

  factory ImageKey.profile(String userId, String filename) =>
      ImageKey(type: ImageType.profilePicture, id: userId, filename: filename);

  factory ImageKey.habitBanner(String habitId, String filename) =>
      ImageKey(type: ImageType.habitBanner, id: habitId, filename: filename);

  factory ImageKey.wishlistItem(String itemId, String filename) =>
      ImageKey(type: ImageType.wishlistItem, id: itemId, filename: filename);
  const ImageKey._();

  // Filename is part of the key so different images stay distinct in the
  // disk cache.
  String get cacheKey => '${type.name}_${id}_$filename';
}
