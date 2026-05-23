import 'package:scope_core/layers/data/remote/api/api_response.dart';
import 'package:scope_core/utils/result.dart';

extension ApiResponseToResult<T> on ApiResponse<T> {
  Result<T> toResult() => switch (this) {
    ValidApiResponse(:final value) => Success(value),
    ApiError(:final code, :final message) => Failure(
      message,
      errorCode: code,
    ),
  };

  // Maps the success value. Use when the caller needs a different type
  // than the raw API response.
  Result<R> mapResult<R>(R Function(T value) mapper) => switch (this) {
    ValidApiResponse(:final value) => Success(mapper(value)),
    ApiError(:final code, :final message) => Failure(
      message,
      errorCode: code,
    ),
  };
}
