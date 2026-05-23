import 'package:freezed_annotation/freezed_annotation.dart';

part 'key_transfer_qr_data.freezed.dart';

// What the source device shows during key transfer: QR content and PIN.
@freezed
abstract class KeyTransferQrData with _$KeyTransferQrData {
  const factory KeyTransferQrData({
    required String qrContent,
    // 6 digits. Never leaves the device.
    required String pin,
    required DateTime expiresAt,
  }) = _KeyTransferQrData;
}
