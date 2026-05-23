import 'package:freezed_annotation/freezed_annotation.dart';

part 'complete_key_transfer_request_dto.freezed.dart';
part 'complete_key_transfer_request_dto.g.dart';

@freezed
abstract class CompleteKeyTransferRequestDto
    with _$CompleteKeyTransferRequestDto {
  const factory CompleteKeyTransferRequestDto({
    required String token,
  }) = _CompleteKeyTransferRequestDto;

  factory CompleteKeyTransferRequestDto.fromJson(
    Map<String, Object?> json,
  ) => _$CompleteKeyTransferRequestDtoFromJson(json);
}
