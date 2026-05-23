import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/models/key_transfer/key_transfer_payload.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

part 'complete_key_transfer_usecase.freezed.dart';

@freezed
abstract class CompleteKeyTransferParams with _$CompleteKeyTransferParams {
  const factory CompleteKeyTransferParams({
    required KeyTransferPayload payload,
    required String pin,
    required EventKeyTransferMethod method,
  }) = _CompleteKeyTransferParams;
}

// Runs on the target device: decrypts the key with the PIN, then marks
// the transfer complete on the server.
@injectable
class CompleteKeyTransferUseCase
    implements UseCase<void, CompleteKeyTransferParams> {
  CompleteKeyTransferUseCase(
    this._encryptionService,
    this._remoteDataSource,
    this._secureStorage,
    this._analyticsService,
  );
  final EncryptionService _encryptionService;
  final RemoteDbDataSource _remoteDataSource;
  final SecureStorageRepository _secureStorage;
  final AnalyticsService _analyticsService;

  @override
  Future<Result<void>> call(CompleteKeyTransferParams params) async {
    LoggerService.logDebug(
      'CompleteKeyTransferUseCase: completing key transfer method=${params.method.name}',
    );
    try {
      final decryptResult = await _encryptionService.decryptKeyFromPayload(
        payload: params.payload,
        pin: params.pin,
      );

      switch (decryptResult) {
        case Failure(:final message):
          LoggerService.logWarning('Key decryption failed: $message');
          return const Failure('Incorrect PIN. Please try again.');

        case Success(:final value):
          // Mark the token used on the server before storing locally.
          final completeResult = await _remoteDataSource.completeKeyTransfer(
            params.payload.token,
          );

          switch (completeResult) {
            case Failure(:final message):
              LoggerService.logError('Failed to complete transfer: $message');
              return const Failure('Transfer failed. Please try again.');
            case Success():
              await _secureStorage.setEncryptionKey(value);

              LoggerService.logDebug('Key transfer completed successfully');

              unawaited(
                _analyticsService.logEvent(
                  AnalyticsEvent.encryptionKeyTransferred(
                    method: params.method,
                  ),
                ),
              );

              return const Success(null);
          }
      }
    } on Exception catch (e, st) {
      LoggerService.logError('Key transfer completion failed', e, st);
      return const Failure('Transfer failed. Please try again.');
    }
  }
}
