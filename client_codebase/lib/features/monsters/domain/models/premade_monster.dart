import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'premade_monster.freezed.dart';

@freezed
abstract class PremadeMonster with _$PremadeMonster implements BaseModel {
  factory PremadeMonster({
    required String id,
    required String name,
    required String description,
    required MonsterClassType monsterClass,
    required int armorWeight,
    required int strengthWeight,
    required int intelligenceWeight,
    required int speedWeight,
    required int luckWeight,
    required int vitalityWeight,
    required String imagePath,
    required bool isDeleted,
    String? iconPath,
    String? element,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _PremadeMonster;
  PremadeMonster._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory PremadeMonster.empty(String id) {
    return PremadeMonster(
      id: id,
      name: '',
      description: '',
      monsterClass: MonsterClassType.brawler,
      armorWeight: 1,
      strengthWeight: 1,
      intelligenceWeight: 1,
      speedWeight: 1,
      luckWeight: 1,
      vitalityWeight: 1,
      imagePath: '',
      isDeleted: false,
    );
  }

  Map<String, int> get archetypeWeights => {
    'armorWeight': armorWeight,
    'strengthWeight': strengthWeight,
    'intelligenceWeight': intelligenceWeight,
    'speedWeight': speedWeight,
    'luckWeight': luckWeight,
    'vitalityWeight': vitalityWeight,
  };

  @override
  final DateTime createdAt;
  @override
  final DateTime updatedAtUtc;
}
