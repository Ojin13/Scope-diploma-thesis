import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_payload.dart';
import 'package:scope_core/layers/domain/services/key_transfer_facade.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/complete_key_transfer_usecase.dart';
import 'package:scope_core/scope_core.dart';

part 'key_transfer_bloc_event.dart';
part 'key_transfer_bloc_state.dart';
part 'key_transfer_bloc.freezed.dart';

@lazySingleton
class KeyTransferBloc extends Bloc<KeyTransferEvent, KeyTransferState> {
  KeyTransferBloc({
    required KeyTransferFacade keyTransferFacade,
    required SnackBarService snackBarService,
  }) : _keyTransferFacade = keyTransferFacade,
       _snackBarService = snackBarService,
       super(const KeyTransferState.initial()) {
    on<KeyTransferEvent>(_onEvent);
  }
  final KeyTransferFacade _keyTransferFacade;
  final SnackBarService _snackBarService;

  // parked until PIN entry
  KeyTransferPayload? _pendingPayload;

  Future<void> _onEvent(
    KeyTransferEvent event,
    Emitter<KeyTransferState> emit,
  ) async {
    await event.map(
      generateQr: (e) => _onGenerateQr(e, emit),
      cancelTransfer: (e) => _onCancelTransfer(e, emit),
      qrExpired: (e) => _onQrExpired(e, emit),
      startScanning: (e) => _onStartScanning(e, emit),
      qrScanned: (e) => _onQrScanned(e, emit),
      submitPin: (e) => _onSubmitPin(e, emit),
      retry: (e) => _onRetry(e, emit),
    );
  }

  Future<void> _onGenerateQr(
    _GenerateQr event,
    Emitter<KeyTransferState> emit,
  ) async {
    emit(const KeyTransferState.generatingQr());

    final result = await _keyTransferFacade.generateKeyTransferQrUseCase(
      NoParams(),
    );

    switch (result) {
      case Success(:final value):
        emit(
          KeyTransferState.displayingQr(
            qrContent: value.qrContent,
            pin: value.pin,
            expiresAt: value.expiresAt,
          ),
        );
      case Failure(:final message):
        _snackBarService.showSnackBar(
          message: 'Failed to generate QR code. Please try again.',
          type: SnackBarType.error,
        );
        emit(KeyTransferState.error(message: message));
    }
  }

  Future<void> _onCancelTransfer(
    _CancelTransfer event,
    Emitter<KeyTransferState> emit,
  ) async {
    emit(const KeyTransferState.initial());
  }

  Future<void> _onQrExpired(
    _QrExpiredEvent event,
    Emitter<KeyTransferState> emit,
  ) async {
    emit(const KeyTransferState.qrExpired());
  }

  Future<void> _onStartScanning(
    _StartScanning event,
    Emitter<KeyTransferState> emit,
  ) async {
    emit(const KeyTransferState.scanning());
  }

  Future<void> _onQrScanned(
    _QrScanned event,
    Emitter<KeyTransferState> emit,
  ) async {
    emit(const KeyTransferState.validatingToken());

    final result = await _keyTransferFacade.validateTransferTokenUseCase(
      event.qrContent,
    );

    switch (result) {
      case Success(:final value):
        _pendingPayload = value;
        emit(KeyTransferState.enteringPin(payload: value));
      case Failure(:final message):
        _snackBarService.showSnackBar(
          message: message,
          type: SnackBarType.error,
        );
        emit(KeyTransferState.error(message: message));
    }
  }

  Future<void> _onSubmitPin(
    _SubmitPin event,
    Emitter<KeyTransferState> emit,
  ) async {
    final payload = _pendingPayload;
    if (payload == null) {
      emit(const KeyTransferState.error(message: 'No pending transfer'));
      return;
    }

    emit(const KeyTransferState.completing());

    final result = await _keyTransferFacade.completeKeyTransferUseCase(
      CompleteKeyTransferParams(
        payload: payload,
        pin: event.pin,
        method: EventKeyTransferMethod.qrCode,
      ),
    );

    switch (result) {
      case Success():
        _pendingPayload = null;
        _snackBarService.showSnackBar(
          message: 'Key transferred successfully!',
          type: SnackBarType.success,
        );
        emit(const KeyTransferState.success());
      case Failure(:final message):
        _snackBarService.showSnackBar(
          message: message,
          type: SnackBarType.error,
        );
        // stay on PIN entry so the user can retry
        emit(KeyTransferState.enteringPin(payload: payload));
    }
  }

  Future<void> _onRetry(_Retry event, Emitter<KeyTransferState> emit) async {
    _pendingPayload = null;
    emit(const KeyTransferState.scanning());
  }
}
