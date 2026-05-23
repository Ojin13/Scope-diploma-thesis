import 'package:freezed_annotation/freezed_annotation.dart';

part 'hmac_key_response_dto.freezed.dart';
part 'hmac_key_response_dto.g.dart';

@freezed
abstract class HmacKeyResponseDto with _$HmacKeyResponseDto {
  const factory HmacKeyResponseDto({
    required String hmacKey,
  }) = _HmacKeyResponseDto;

  factory HmacKeyResponseDto.fromJson(Map<String, dynamic> json) =>
      _$HmacKeyResponseDtoFromJson(json);
}
