part of 'key_transfer_bloc.dart';

@freezed
sealed class KeyTransferState with _$KeyTransferState {
  // source device
  const factory KeyTransferState.initial() = _Initial;
  const factory KeyTransferState.generatingQr() = _GeneratingQr;
  const factory KeyTransferState.displayingQr({
    required String qrContent,
    required String pin,
    required DateTime expiresAt,
  }) = _DisplayingQr;
  const factory KeyTransferState.qrExpired() = _QrExpired;

  // target device
  const factory KeyTransferState.scanning() = _Scanning;
  const factory KeyTransferState.validatingToken() = _ValidatingToken;
  const factory KeyTransferState.enteringPin({
    required KeyTransferPayload payload,
  }) = _EnteringPin;
  const factory KeyTransferState.completing() = _Completing;
  const factory KeyTransferState.success() = _TransferSuccess;
  const factory KeyTransferState.error({required String message}) = _Error;
}
