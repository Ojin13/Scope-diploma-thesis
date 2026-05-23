import 'package:freezed_annotation/freezed_annotation.dart';

part 'infocard_dto.freezed.dart';
part 'infocard_dto.g.dart';

@freezed
abstract class InfocardDto with _$InfocardDto {
  const factory InfocardDto({
    required String id,
    required String name,
    required String content,
    required bool isRead,
    required String timePeriodId,
    required String goalId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? imagePath,
    @Default(0) int sortOrder,
  }) = _InfocardDto;

  factory InfocardDto.fromJson(Map<String, Object?> json) =>
      _$InfocardDtoFromJson(json);
}
