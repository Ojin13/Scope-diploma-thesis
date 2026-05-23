import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

class SoldierClassService {
  SoldierClassService._();

  static String getName(SoldierClassType soldierClass) {
    switch (soldierClass) {
      case SoldierClassType.knight:
        return 'Knight';
      case SoldierClassType.mage:
        return 'Mage';
      case SoldierClassType.healer:
        return 'Healer';
      case SoldierClassType.bard:
        return 'Bard';
    }
  }

  static String getDescription(SoldierClassType soldierClass) {
    switch (soldierClass) {
      case SoldierClassType.knight:
        return 'Knights are brave warriors skilled both in close-combat and '
            'defense. They have a lot of HP and high damage output.';
      case SoldierClassType.mage:
        return 'Mages are masters of elemental magic, wielding powerful spells '
            'to devastate their foes from a distance. They have very high '
            'damage output but low defense.';
      case SoldierClassType.healer:
        return 'Healers are vital support units who use restorative magic to '
            'mend wounds and cure ailments. They have moderate defense and '
            'low damage output but excel in keeping allies alive.';
      case SoldierClassType.bard:
        return 'Bards are charismatic performers who inspire and bolster their '
            'allies through music and storytelling. They have balanced stats '
            'and provide various buffs to the team.';
    }
  }
}
