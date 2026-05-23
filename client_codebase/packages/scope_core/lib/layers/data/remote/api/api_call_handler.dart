import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/remote/api/api_response.dart';
import 'package:scope_core/layers/data/remote/api/base_api_errors.dart';
import 'package:scope_core/layers/data/remote/dto/api_error/error_response_dto.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/api_error_code.dart';

@injectable
class ApiCallHandler {
  Future<ApiResponse<T>> handle<T>(Future<T> Function() apiCall) async {
    try {
      final result = await apiCall();
      return ValidApiResponse<T>(result);
    } on DioException catch (e, stackTrace) {
      final method = e.requestOptions.method;
      final path = e.requestOptions.path;
      final status = e.response?.statusCode;
      final body = e.response?.data;
      LoggerService.logError(
        'API error [${e.type.name}] $method $path status=$status body=$body',
        e,
        stackTrace,
      );

      if (e.response == null) {
        return BaseApiErrors.noResponse<T>();
      }

      return _parseErrorResponse<T>(e.response!);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Unknown API error', e, stackTrace);
      return BaseApiErrors.unknownError<T>();
      // Catches TypeError from JSON deserialization when fields are missing.
      // ignore: avoid_catching_errors
    } on Error catch (e, stackTrace) {
      LoggerService.logError('API deserialization error', e, stackTrace);
      return BaseApiErrors.unknownError<T>();
    }
  }

  ApiError<T> _parseErrorResponse<T>(Response<dynamic> response) {
    try {
      final responseData = response.data as Map<String, dynamic>?;
      if (responseData == null) {
        return BaseApiErrors.responseParsingFailed<T>();
      }

      final errorDto = ErrorResponseDto.fromJson(responseData);

      return ApiError<T>(
        code: ApiErrorCode.fromServerCode(errorDto.errorCode),
        message: errorDto.message,
        statusCode: response.statusCode,
        // Already UTC, toUtc is just defensive.
        serverResetAtUtc: errorDto.serverResetAtUtc?.toUtc(),
      );
    } on Exception catch (parseError, stackTrace) {
      LoggerService.logError(
        'Failed to parse error response',
        parseError,
        stackTrace,
      );
      return BaseApiErrors.responseParsingFailed<T>();
    }
  }
}
