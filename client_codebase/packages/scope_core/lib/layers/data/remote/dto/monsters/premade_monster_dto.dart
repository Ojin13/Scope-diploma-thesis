import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';

part 'premade_monster_dto.freezed.dart';
part 'premade_monster_dto.g.dart';

@freezed
abstract class PremadeMonsterDto with _$PremadeMonsterDto {
  const factory PremadeMonsterDto({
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
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
    String? iconPath,
    String? element,
  }) = _PremadeMonsterDto;

  factory PremadeMonsterDto.fromJson(Map<String, Object?> json) =>
      _$PremadeMonsterDtoFromJson(json);
}
