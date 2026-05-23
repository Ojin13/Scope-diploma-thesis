import 'package:freezed_annotation/freezed_annotation.dart';

part 'reset_account_response_dto.freezed.dart';
part 'reset_account_response_dto.g.dart';

@freezed
abstract class ResetAccountResponseDto with _$ResetAccountResponseDto {
  const factory ResetAccountResponseDto({
    required bool success,
    // Server's new ResetAt in UTC. ResetAccountUseCase copies it into
    // the local user row so the first sync after a self-reset doesn't
    // 409. Null when success is false.
    DateTime? resetAtUtc,
  }) = _ResetAccountResponseDto;

  factory ResetAccountResponseDto.fromJson(Map<String, Object?> json) =>
      _$ResetAccountResponseDtoFromJson(json);
}
