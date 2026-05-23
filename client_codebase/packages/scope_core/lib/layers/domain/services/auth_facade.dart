import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/usecases/encryption/regenerate_recovery_code_usecase.dart';
import 'package:scope_core/layers/domain/usecases/encryption/restore_key_from_recovery_code_usecase.dart';
import 'package:scope_core/layers/domain/usecases/key_transfer/check_encryption_key_exists_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/anon_register_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/apply_remote_account_deletion_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/apply_remote_reset_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/change_password_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/delete_account_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/delete_anonymous_account_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/get_current_user_data_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/link_anon_account_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/login_with_email_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/register_with_email_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/reset_account_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/send_password_reset_email_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/sign_in_with_apple_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/sign_in_with_google_usecase.dart';
import 'package:scope_core/layers/domain/usecases/users/sign_out_usecase.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class AuthFacade {
  AuthFacade(
    this._authRepository,
    this.anonRegisterUsecase,
    this.linkAnonAccountUsecase,
    this.signOutUseCase,
    this.registerWithEmailUsecase,
    this.getCurrentUserDataUseCase,
    this.loginWithEmailUsecase,
    this.signInWithGoogleUseCase,
    this.signInWithAppleUseCase,
    this.checkEncryptionKeyExistsUseCase,
    this.restoreKeyFromRecoveryCodeUseCase,
    this.regenerateRecoveryCodeUseCase,
    this.sendPasswordResetEmailUseCase,
    this.changePasswordUseCase,
    this.deleteAccountUseCase,
    this.deleteAnonymousAccountUseCase,
    this.resetAccountUseCase,
    this.applyRemoteResetUseCase,
    this.applyRemoteAccountDeletionUseCase,
  );

  final AuthRepository _authRepository;

  bool hasPasswordProvider() => _authRepository.hasPasswordProvider();

  bool hasGoogleProvider() => _authRepository.hasGoogleProvider();

  bool hasAppleProvider() => _authRepository.hasAppleProvider();

  Future<Result<void>> reauthenticate({required String password}) =>
      _authRepository.reauthenticate(password: password);

  final AnonRegisterUseCase anonRegisterUsecase;
  final LinkAnonAccountUseCase linkAnonAccountUsecase;
  final RegisterWithEmailUseCase registerWithEmailUsecase;
  final SignOutUseCase signOutUseCase;
  final GetCurrentUserDataUseCase getCurrentUserDataUseCase;
  final LoginWithEmailUseCase loginWithEmailUsecase;
  final SignInWithGoogleUseCase signInWithGoogleUseCase;
  final SignInWithAppleUseCase signInWithAppleUseCase;
  final CheckEncryptionKeyExistsUseCase checkEncryptionKeyExistsUseCase;
  final RestoreKeyFromRecoveryCodeUseCase restoreKeyFromRecoveryCodeUseCase;
  final RegenerateRecoveryCodeUseCase regenerateRecoveryCodeUseCase;
  final SendPasswordResetEmailUseCase sendPasswordResetEmailUseCase;
  final ChangePasswordUseCase changePasswordUseCase;
  final DeleteAccountUseCase deleteAccountUseCase;
  final DeleteAnonymousAccountUseCase deleteAnonymousAccountUseCase;
  final ResetAccountUseCase resetAccountUseCase;
  final ApplyRemoteResetUseCase applyRemoteResetUseCase;
  final ApplyRemoteAccountDeletionUseCase applyRemoteAccountDeletionUseCase;
}
