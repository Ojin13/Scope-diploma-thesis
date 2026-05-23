import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_user_response_dto.freezed.dart';
part 'create_user_response_dto.g.dart';

@freezed
abstract class CreateUserResponseDto with _$CreateUserResponseDto {
  const factory CreateUserResponseDto({required String userId}) =
      _CreateUserResponseDto;

  factory CreateUserResponseDto.fromJson(Map<String, Object?> json) =>
      _$CreateUserResponseDtoFromJson(json);
}
