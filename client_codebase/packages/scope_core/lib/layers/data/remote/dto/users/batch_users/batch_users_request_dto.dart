import 'package:freezed_annotation/freezed_annotation.dart';

part 'batch_users_request_dto.freezed.dart';
part 'batch_users_request_dto.g.dart';

@freezed
abstract class BatchUsersRequestDto with _$BatchUsersRequestDto {
  const factory BatchUsersRequestDto({
    required List<String> userIds,
  }) = _BatchUsersRequestDto;

  factory BatchUsersRequestDto.fromJson(Map<String, Object?> json) =>
      _$BatchUsersRequestDtoFromJson(json);
}
