import 'package:freezed_annotation/freezed_annotation.dart';

part 'premade_infocard_dto.freezed.dart';
part 'premade_infocard_dto.g.dart';

@freezed
abstract class PremadeInfocardDto with _$PremadeInfocardDto {
  const factory PremadeInfocardDto({
    required String id,
    required String name,
    required String content,
    required String premadeGoalId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,

    String? imagePath,
    @Default(0) int sortOrder,
  }) = _PremadeInfocardDto;

  factory PremadeInfocardDto.fromJson(Map<String, Object?> json) =>
      _$PremadeInfocardDtoFromJson(json);
}
