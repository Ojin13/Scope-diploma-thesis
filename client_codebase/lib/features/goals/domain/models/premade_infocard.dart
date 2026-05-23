import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_infocard.freezed.dart';

@freezed
abstract class PremadeInfocard with _$PremadeInfocard implements BaseModel {
  factory PremadeInfocard({
    required String id,
    required String name,
    required String content,
    required String premadeGoalId,
    required bool isDeleted,

    String? imagePath,
    @Default(0) int sortOrder,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeInfocard;
  PremadeInfocard._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory PremadeInfocard.empty(String id) {
    return PremadeInfocard(
      id: id,
      name: '',
      content: '',
      premadeGoalId: '',
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
