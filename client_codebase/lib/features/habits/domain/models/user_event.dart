import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'user_event.freezed.dart';

@freezed
abstract class UserEvent with _$UserEvent implements BaseModel {
  factory UserEvent({
    required String id,
    required UserEventType eventType,
    required String eventData,
    required bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _UserEvent;
  UserEvent._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
