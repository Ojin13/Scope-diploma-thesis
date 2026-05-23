import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';

typedef StatType = IdentityAttributes;

class ApplyStatsDto {
  const ApplyStatsDto({
    required this.soldierId,
    required this.soldierClass,
    required this.level,
    required this.armor,
    required this.strength,
    required this.intelligence,
    required this.speed,
    required this.luck,
    required this.vitality,
  });
  final String soldierId;
  final SoldierClassType soldierClass;
  final int level;
  final int armor;
  final int strength;
  final int intelligence;
  final int speed;
  final int luck;
  final int vitality;
}
