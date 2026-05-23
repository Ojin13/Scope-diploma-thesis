import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'adventure_quest_monster.freezed.dart';

@freezed
abstract class AdventureQuestMonster
    with _$AdventureQuestMonster
    implements BaseModel {
  factory AdventureQuestMonster({
    required String id,
    required String adventureQuestId,
    required String premadeMonsterId,
    required String userId,
    required int level,
    required int position,
    @Default(1.0) double powerScalar,
    @Default(false) bool isBoss,
    @Default(false) bool isDeleted,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _AdventureQuestMonster;

  AdventureQuestMonster._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
