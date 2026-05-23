import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/check_encryption_key_exists_usecase.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/complete_key_transfer_usecase.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/generate_key_transfer_qr_usecase.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/validate_transfer_token_usecase.dart';

@injectable
class KeyTransferFacade {
  KeyTransferFacade(
    this.generateKeyTransferQrUseCase,
    this.validateTransferTokenUseCase,
    this.completeKeyTransferUseCase,
    this.checkEncryptionKeyExistsUseCase,
  );
  final GenerateKeyTransferQrUseCase generateKeyTransferQrUseCase;
  final ValidateTransferTokenUseCase validateTransferTokenUseCase;
  final CompleteKeyTransferUseCase completeKeyTransferUseCase;
  final CheckEncryptionKeyExistsUseCase checkEncryptionKeyExistsUseCase;
}
