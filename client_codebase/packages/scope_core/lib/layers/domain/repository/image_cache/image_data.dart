class ImageData {
  const ImageData({
    required this.signedUrl,
    required this.cacheKey,
    required this.expiresAt,
  });

  // Null if the URL fetch failed; the image may still live in the disk cache.
  final String? signedUrl;

  final String cacheKey;

  // When the signed URL expires. If signedUrl is null, this is when to
  // retry fetching the URL.
  final DateTime expiresAt;
}
