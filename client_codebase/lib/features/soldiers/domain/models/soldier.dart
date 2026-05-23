import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'soldier.freezed.dart';

@freezed
abstract class Soldier with _$Soldier implements BaseModel {
  factory Soldier({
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
    required bool isDeleted,
    @Default(1) int level,
    @Default(100) int maxHp,
    @Default(85) int currentHp,
    @Default('') String imagePath,
    DateTime? createdAt,
    DateTime? updatedAtUtc,
  }) = _Soldier;
  Soldier._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.utcNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory Soldier.empty(String id) {
    return Soldier(
      id: id,
      habitId: '',
      name: '',
      soldierClass: SoldierClassType.knight,
      armor: 0,
      strength: 0,
      intelligence: 0,
      speed: 0,
      luck: 0,
      vitality: 0,
      isDeleted: false,
    );
  }

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
