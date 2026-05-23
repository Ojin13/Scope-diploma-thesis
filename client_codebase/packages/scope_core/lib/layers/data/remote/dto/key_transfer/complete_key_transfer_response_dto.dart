import 'package:freezed_annotation/freezed_annotation.dart';

part 'complete_key_transfer_response_dto.freezed.dart';
part 'complete_key_transfer_response_dto.g.dart';

@freezed
abstract class CompleteKeyTransferResponseDto
    with _$CompleteKeyTransferResponseDto {
  const factory CompleteKeyTransferResponseDto({
    required bool success,
  }) = _CompleteKeyTransferResponseDto;

  factory CompleteKeyTransferResponseDto.fromJson(
    Map<String, Object?> json,
  ) => _$CompleteKeyTransferResponseDtoFromJson(json);
}
