import 'package:scope_core/layers/data/remote/api/api_response.dart';
import 'package:scope_core/utils/api_error_code.dart';

// Factories for errors that didn't come from the backend (network down,
// parse failure, etc). Used by the call handler and interceptors.
class BaseApiErrors {
  static ApiError<T> noResponse<T>() => const ApiError(
    code: ApiErrorCode.noResponse,
    message: 'No response received from the server.',
  );

  static ApiError<T> responseParsingFailed<T>() => const ApiError(
    code: ApiErrorCode.responseParsingFailed,
    message: 'Failed to parse server response.',
  );

  static ApiError<T> unknownError<T>() => const ApiError(
    code: ApiErrorCode.unknownError,
    message: 'An unexpected error occurred.',
  );
}
