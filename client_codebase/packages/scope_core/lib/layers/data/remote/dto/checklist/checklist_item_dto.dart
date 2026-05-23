import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';

part 'checklist_item_dto.freezed.dart';
part 'checklist_item_dto.g.dart';

@freezed
abstract class ChecklistItemDto with _$ChecklistItemDto {
  const factory ChecklistItemDto({
    required String id,
    required ChecklistItemType itemType,
    required bool isCompleted,
    required DateTime? completedAtUtc,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _ChecklistItemDto;

  factory ChecklistItemDto.fromJson(Map<String, Object?> json) =>
      _$ChecklistItemDtoFromJson(json);
}
