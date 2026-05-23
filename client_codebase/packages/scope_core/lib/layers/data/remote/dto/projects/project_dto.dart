import 'package:freezed_annotation/freezed_annotation.dart';

part 'project_dto.freezed.dart';
part 'project_dto.g.dart';

@freezed
abstract class ProjectDto with _$ProjectDto {
  const factory ProjectDto({
    required String id,
    required String name,
    required String description,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _ProjectDto;

  factory ProjectDto.fromJson(Map<String, Object?> json) =>
      _$ProjectDtoFromJson(json);
}
