import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'checklist_item.freezed.dart';

@freezed
abstract class ChecklistItem with _$ChecklistItem implements BaseModel {
  factory ChecklistItem({
    required String id,
    required ChecklistItemType itemType,
    required bool isCompleted,
    required bool isDeleted,
    DateTime? completedAtUtc,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _ChecklistItem;
  ChecklistItem._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
