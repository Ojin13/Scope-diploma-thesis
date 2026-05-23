import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'inventory_entry.freezed.dart';

@freezed
abstract class InventoryEntry with _$InventoryEntry implements BaseModel {
  factory InventoryEntry({
    required String id,
    required String itemId,
    required bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _InventoryEntry;
  InventoryEntry._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
