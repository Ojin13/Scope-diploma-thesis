import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'infocard.freezed.dart';

@freezed
abstract class Infocard with _$Infocard implements BaseModel {
  factory Infocard({
    required String id,
    required String name,
    required String content,
    required bool isRead,
    required TimePeriod timePeriod,
    required String goalId,
    required bool isDeleted,
    String? imagePath,
    @Default(0) int sortOrder,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _Infocard;
  Infocard._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory Infocard.empty(String id) {
    return Infocard(
      id: id,
      name: '',
      content: '',
      isRead: false,
      goalId: '',
      timePeriod: TimePeriod.empty(''),
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
