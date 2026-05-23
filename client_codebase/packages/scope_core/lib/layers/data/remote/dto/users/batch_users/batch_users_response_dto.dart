import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'batch_users_response_dto.freezed.dart';
part 'batch_users_response_dto.g.dart';

@freezed
abstract class BatchUserDto with _$BatchUserDto {
  const factory BatchUserDto({
    required String id,
    required String userName,
    @Default(0) int expAmount,
    AvatarClass? avatarClass,
    String? profilePictureFilename,
  }) = _BatchUserDto;

  factory BatchUserDto.fromJson(Map<String, Object?> json) =>
      _$BatchUserDtoFromJson(json);
}

@freezed
abstract class BatchUsersResponseDto with _$BatchUsersResponseDto {
  const factory BatchUsersResponseDto({
    required List<BatchUserDto> users,
  }) = _BatchUsersResponseDto;

  factory BatchUsersResponseDto.fromJson(Map<String, Object?> json) =>
      _$BatchUsersResponseDtoFromJson(json);
}
