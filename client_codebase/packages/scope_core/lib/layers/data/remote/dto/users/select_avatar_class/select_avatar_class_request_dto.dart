import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'select_avatar_class_request_dto.freezed.dart';
part 'select_avatar_class_request_dto.g.dart';

@freezed
abstract class SelectAvatarClassRequestDto with _$SelectAvatarClassRequestDto {
  const factory SelectAvatarClassRequestDto({
    required AvatarClass avatarClass,
    required int armor,
    required int strength,
    required int intelligence,
    required int speed,
    required int luck,
    required int vitality,
  }) = _SelectAvatarClassRequestDto;

  factory SelectAvatarClassRequestDto.fromJson(Map<String, Object?> json) =>
      _$SelectAvatarClassRequestDtoFromJson(json);
}
