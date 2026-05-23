import 'package:scope_core/utils/api_error_code.dart';

String emailAuthErrorMessage(
  ApiErrorCode? code, {
  required bool isRegistration,
}) {
  switch (code) {
    case ApiErrorCode.emailAlreadyInUse:
    case ApiErrorCode.userAlreadyExists:
      return 'An account with this email already exists. Try signing in instead.';
    case ApiErrorCode.weakPassword:
      return 'Password is too weak. Please choose a stronger one.';
    case ApiErrorCode.invalidEmail:
      return 'Please enter a valid email address.';
    case ApiErrorCode.invalidCredentials:
      return 'Incorrect email or password.';
    case ApiErrorCode.userDisabled:
      return 'This account has been disabled. Please contact support.';
    case ApiErrorCode.tooManyRequests:
      return 'Too many attempts. Please wait a moment and try again.';
    // fallback for unknown or unmapped codes
    // ignore: no_default_cases
    default:
      return isRegistration
          ? 'Failed to register. Please try again.'
          : 'Failed to sign in. Please try again.';
  }
}

// user typed something wrong, retry with same input is pointless
bool isUserInputAuthError(ApiErrorCode? code) {
  switch (code) {
    case ApiErrorCode.emailAlreadyInUse:
    case ApiErrorCode.userAlreadyExists:
    case ApiErrorCode.weakPassword:
    case ApiErrorCode.invalidEmail:
    case ApiErrorCode.invalidCredentials:
    case ApiErrorCode.userDisabled:
      return true;
    // fallback for unknown or unmapped codes
    // ignore: no_default_cases
    default:
      return false;
  }
}
