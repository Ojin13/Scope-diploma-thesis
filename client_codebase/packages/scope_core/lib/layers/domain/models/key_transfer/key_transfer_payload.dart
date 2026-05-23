import 'package:freezed_annotation/freezed_annotation.dart';

part 'key_transfer_payload.freezed.dart';
part 'key_transfer_payload.g.dart';

// QR payload for key transfer. Short JSON keys keep the QR code small.
@freezed
abstract class KeyTransferPayload with _$KeyTransferPayload {
  const factory KeyTransferPayload({
    // Payload format version.
    // ignore: invalid_annotation_target
    @JsonKey(name: 'v') required int version,

    // Server-tracked token for one-time validation.
    // ignore: invalid_annotation_target
    @JsonKey(name: 't') required String token,

    // PBKDF2 salt, base64.
    // ignore: invalid_annotation_target
    @JsonKey(name: 's') required String salt,

    // Main encryption key wrapped by the PIN-derived key, base64.
    // ignore: invalid_annotation_target
    @JsonKey(name: 'k') required String encryptedKey,
  }) = _KeyTransferPayload;

  factory KeyTransferPayload.fromJson(Map<String, Object?> json) =>
      _$KeyTransferPayloadFromJson(json);
}
