import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_response_dto.freezed.dart';
part 'error_response_dto.g.dart';

@freezed
abstract class ErrorResponseDto with _$ErrorResponseDto {
  const factory ErrorResponseDto({
    required int statusCode,
    required String errorCode,
    required String message,
    // Set on RESET_REQUIRED 409 bodies. Client must copy this into the
    // local user row before retrying, or the next sync 409s again.
    // Null for every other error.
    DateTime? serverResetAtUtc,
  }) = _ErrorResponseDto;

  factory ErrorResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ErrorResponseDtoFromJson(json);
}
