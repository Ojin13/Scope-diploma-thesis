import 'package:scope_core/utils/api_error_code.dart';

sealed class ApiResponse<T> {
  const ApiResponse();
}

final class ValidApiResponse<T> extends ApiResponse<T> {
  const ValidApiResponse(this.value);
  final T value;
}

final class ApiError<T> extends ApiResponse<T> {
  const ApiError({
    required this.code,
    required this.message,
    this.statusCode,
    this.serverResetAtUtc,
  });

  final ApiErrorCode code;

  // Technical message for logs. Never show to users.
  final String message;

  // Null for client-side errors.
  final int? statusCode;

  // Set on RESET_REQUIRED 409 responses. Callers copy this into the
  // local user's lastResetAtUtc so the next sync passes the barrier.
  final DateTime? serverResetAtUtc;
}
