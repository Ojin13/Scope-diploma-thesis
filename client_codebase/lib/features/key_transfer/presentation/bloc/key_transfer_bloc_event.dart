part of 'key_transfer_bloc.dart';

@freezed
sealed class KeyTransferEvent with _$KeyTransferEvent {
  // source device
  const factory KeyTransferEvent.generateQr() = _GenerateQr;
  const factory KeyTransferEvent.cancelTransfer() = _CancelTransfer;
  const factory KeyTransferEvent.qrExpired() = _QrExpiredEvent;

  // target device
  const factory KeyTransferEvent.startScanning() = _StartScanning;
  const factory KeyTransferEvent.qrScanned(String qrContent) = _QrScanned;
  const factory KeyTransferEvent.submitPin(String pin) = _SubmitPin;
  const factory KeyTransferEvent.retry() = _Retry;
}
