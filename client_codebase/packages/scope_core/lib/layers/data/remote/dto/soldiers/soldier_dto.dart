import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

part 'soldier_dto.freezed.dart';
part 'soldier_dto.g.dart';

@freezed
abstract class SoldierDto with _$SoldierDto {
  const factory SoldierDto({
    required String id,
    required String habitId,
    required String name,
    required SoldierClassType soldierClass,
    required int armor,
    required int strength,
    required int intelligence,
    required int speed,
    required int luck,
    required int vitality,
    required DateTime createdAt,
    required DateTime updatedAt,
    required bool isDeleted,
  }) = _SoldierDto;

  factory SoldierDto.fromJson(Map<String, Object?> json) =>
      _$SoldierDtoFromJson(json);
}
