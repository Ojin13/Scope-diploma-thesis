import 'package:freezed_annotation/freezed_annotation.dart';

part 'delete_account_response_dto.freezed.dart';
part 'delete_account_response_dto.g.dart';

@freezed
abstract class DeleteAccountResponseDto with _$DeleteAccountResponseDto {
  const factory DeleteAccountResponseDto({required bool success}) =
      _DeleteAccountResponseDto;

  factory DeleteAccountResponseDto.fromJson(Map<String, Object?> json) =>
      _$DeleteAccountResponseDtoFromJson(json);
}
