import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_qr_data.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// Runs on the source device to produce a QR plus PIN for key transfer.
@injectable
class GenerateKeyTransferQrUseCase
    implements UseCase<KeyTransferQrData, NoParams> {
  GenerateKeyTransferQrUseCase(this._encryptionService, this._remoteDataSource);
  final EncryptionService _encryptionService;
  final RemoteDbDataSource _remoteDataSource;

  @override
  Future<Result<KeyTransferQrData>> call(NoParams _) async {
    LoggerService.logDebug(
      'GenerateKeyTransferQrUseCase: generating key transfer QR',
    );
    try {
      final serverResponse = await _remoteDataSource.createKeyTransfer();

      switch (serverResponse) {
        case Failure(:final message):
          LoggerService.logError('Failed to create key transfer: $message');
          return Failure(message);
        case Success(:final value):
          final pin = _encryptionService.generateTransferPin();

          final payload = await _encryptionService.createTransferPayload(
            token: value.token,
            pin: pin,
          );

          final qrData = KeyTransferQrData(
            qrContent: jsonEncode(payload.toJson()),
            pin: pin,
            // User-facing countdown, render in local time.
            expiresAt: value.expiresAt.toLocal(),
          );

          LoggerService.logDebug(
            'GenerateKeyTransferQrUseCase: QR generated expiresAt=${value.expiresAt.toIso8601String()}',
          );
          return Success(qrData);
      }
    } on Exception catch (e, st) {
      const msg = 'Failed to generate key transfer QR';
      LoggerService.logError(msg, e, st);
      return const Failure(msg);
    }
  }
}
