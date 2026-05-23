import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_payload.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_reason.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

// Runs on the target device: parses the QR and checks the token with
// the server.
@injectable
class ValidateTransferTokenUseCase
    implements UseCase<KeyTransferPayload, String> {
  ValidateTransferTokenUseCase(this._remoteDataSource, this._encryptionService);
  final RemoteDbDataSource _remoteDataSource;
  final EncryptionService _encryptionService;

  // qrContent is the string scanned from the source device.
  @override
  Future<Result<KeyTransferPayload>> call(String qrContent) async {
    try {
      final payload = _encryptionService.parseQrContent(qrContent);
      if (payload == null) {
        return const Failure('Invalid QR code format');
      }

      final response = await _remoteDataSource.validateKeyTransferToken(
        payload.token,
      );

      switch (response) {
        case Failure(:final message):
          LoggerService.logWarning('Token validation request failed: $message');
          return const Failure('Failed to validate QR code. Please try again.');
        case Success(:final value):
          if (!value.valid) {
            final reason = switch (value.reason) {
              KeyTransferReason.expired => 'This QR code has expired',
              KeyTransferReason.used => 'This QR code has already been used',
              _ => 'Invalid QR code',
            };
            LoggerService.logWarning(
              'Token validation failed: ${value.reason}',
            );
            return Failure(reason);
          }

          LoggerService.logDebug('Token validated successfully');
          return Success(payload);
      }
    } on Exception catch (e, st) {
      LoggerService.logError('Token validation error', e, st);
      return const Failure('Failed to validate QR code. Please try again.');
    }
  }
}
