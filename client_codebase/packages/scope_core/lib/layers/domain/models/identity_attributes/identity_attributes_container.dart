import 'package:scope_core/layers/domain/models/identity_attributes/identity_attributes.dart';

class IdentityAttributesContainer {
  const IdentityAttributesContainer({
    required this.armor,
    required this.strength,
    required this.intelligence,
    required this.speed,
    required this.luck,
    required this.vitality,
  });

  const IdentityAttributesContainer.zero()
    : armor = 0,
      strength = 0,
      intelligence = 0,
      speed = 0,
      luck = 0,
      vitality = 0;

  final int armor;
  final int strength;
  final int intelligence;
  final int speed;
  final int luck;
  final int vitality;

  int get total => armor + strength + intelligence + speed + luck + vitality;

  int valueOf(IdentityAttributes statType) {
    switch (statType) {
      case IdentityAttributes.armor:
        return armor;
      case IdentityAttributes.strength:
        return strength;
      case IdentityAttributes.intelligence:
        return intelligence;
      case IdentityAttributes.speed:
        return speed;
      case IdentityAttributes.luck:
        return luck;
      case IdentityAttributes.vitality:
        return vitality;
    }
  }
}
