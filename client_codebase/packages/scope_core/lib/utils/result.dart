import 'package:scope_core/utils/api_error_code.dart';

sealed class Result<T> {
  const Result();

  T? getValue() {
    if (this is Success<T>) {
      return (this as Success<T>).value;
    }
    return null;
  }

  T getOrDefault(T defaultValue) {
    if (this is Success<T>) {
      return (this as Success<T>).value;
    }
    return defaultValue;
  }

  String? getFailureMessage() {
    if (this is Failure<T>) {
      return (this as Failure<T>).message;
    }
    return null;
  }
}

final class Success<T> extends Result<T> {
  const Success(this.value);
  final T value;
}

final class Failure<T> extends Result<T> {
  const Failure(this.message, {this.errorCode});
  final String message;
  final ApiErrorCode? errorCode;
}
