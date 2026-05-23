import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/class_combat_profile.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/layers/data/local/tables/habits/habit_category_type.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/scope_core.dart';

class SoldierStatsService {
  SoldierStatsService._();

  // speed is kept in 4-6 to match monster range in the CTB tick system
  static final Map<SoldierClassType, SoldierInitialStats> _initialStats = {
    SoldierClassType.knight: const SoldierInitialStats(
      armor: 4,
      strength: 3,
      intelligence: 1,
      speed: 4,
      luck: 1,
      vitality: 4,
    ),
    SoldierClassType.mage: const SoldierInitialStats(
      armor: 1,
      strength: 2,
      intelligence: 6,
      speed: 5,
      luck: 2,
      vitality: 1,
    ),
    SoldierClassType.healer: const SoldierInitialStats(
      armor: 2,
      strength: 1,
      intelligence: 4,
      speed: 4,
      luck: 2,
      vitality: 4,
    ),
    SoldierClassType.bard: const SoldierInitialStats(
      armor: 2,
      strength: 2,
      intelligence: 3,
      speed: 6,
      luck: 3,
      vitality: 2,
    ),
  };

  static const SoldierInitialStats _defaultStats = SoldierInitialStats(
    armor: 2,
    strength: 2,
    intelligence: 3,
    speed: 5,
    luck: 2,
    vitality: 3,
  );

  static SoldierInitialStats getInitialStats(SoldierClassType soldierClass) {
    return _initialStats[soldierClass] ?? _defaultStats;
  }

  static const int maxStatValue = 99;

  static const int skillPointsPerLevel = 3;

  static final CombatSheetService _combatSheetService = CombatSheetService();

  // demonCategory, if set, swaps the soldier image for the demon image
  static Soldier hydrateSoldier({
    required Soldier soldier,
    required int level,
    required double hpPercentage,
    HabitCategoryType? demonCategory,
  }) {
    final identityAttributes = BattleCombatStats(
      armor: soldier.armor,
      strength: soldier.strength,
      intelligence: soldier.intelligence,
      speed: soldier.speed,
      luck: soldier.luck,
      vitality: soldier.vitality,
    );
    final profile = ClassCombatProfile.soldierProfiles[soldier.soldierClass]!;
    final combatSheet = _combatSheetService.derive(
      baseline: profile.toBaseline(),
      identityAttributes: identityAttributes,
    );
    final maxHp = combatSheet.maxHp;
    final currentHp = (maxHp * (hpPercentage / 100)).round();
    final imagePath = demonCategory != null
        ? getDemonImagePath(demonCategory)
        : getImagePath(soldier.soldierClass, level);

    return soldier.copyWith(
      level: level,
      maxHp: maxHp,
      currentHp: currentHp,
      imagePath: imagePath,
    );
  }

  // weak: 1-4, medium: 5-9, strong: 10+
  static String getImageVariant(int level) {
    if (level < 5) {
      return 'weak';
    } else if (level < 10) {
      return 'medium';
    } else {
      return 'strong';
    }
  }

  static String _getClassNameForPath(SoldierClassType soldierClass) {
    switch (soldierClass) {
      case SoldierClassType.knight:
        return 'knight';
      case SoldierClassType.mage:
        return 'mage';
      case SoldierClassType.healer:
        return 'healer';
      case SoldierClassType.bard:
        return 'bard';
    }
  }

  static String getImagePath(SoldierClassType soldierClass, int level) {
    final className = _getClassNameForPath(soldierClass);
    final variant = getImageVariant(level);
    return 'lib/app/assets/images/soldiers/$className/${className}_soldier_$variant.png';
  }

  static String getDemonImagePath(HabitCategoryType category) {
    final demonName = switch (category) {
      HabitCategoryType.wrath => 'wrath',
      HabitCategoryType.pride => 'pride',
      HabitCategoryType.sloth => 'sloth',
      HabitCategoryType.lust => 'lust',
      HabitCategoryType.gluttony => 'gluttony',
      HabitCategoryType.envy => 'envy',
      HabitCategoryType.greed => 'greed',
      // otherDemon and any good habit category fall back here
      _ => 'wrath',
    };
    return 'lib/app/assets/images/demons/${demonName}_demon.png';
  }

  static int calculateTotalSkillPoints(int level) {
    return IdentityAttributesAllocationService.calculateTotalSkillPoints(
      level: level,
      pointsPerLevel: skillPointsPerLevel,
    );
  }

  static int calculateSpentSkillPoints(Soldier soldier) {
    final initial = getInitialStats(soldier.soldierClass);

    return IdentityAttributesAllocationService.calculateSpentSkillPoints(
      current: IdentityAttributesContainer(
        armor: soldier.armor,
        strength: soldier.strength,
        intelligence: soldier.intelligence,
        speed: soldier.speed,
        luck: soldier.luck,
        vitality: soldier.vitality,
      ),
      baseline: IdentityAttributesContainer(
        armor: initial.armor,
        strength: initial.strength,
        intelligence: initial.intelligence,
        speed: initial.speed,
        luck: initial.luck,
        vitality: initial.vitality,
      ),
    );
  }

  static int calculateAvailableSkillPoints(Soldier soldier, int pendingTotal) {
    final initial = getInitialStats(soldier.soldierClass);
    return IdentityAttributesAllocationService.calculateAvailableSkillPoints(
      level: soldier.level,
      current: IdentityAttributesContainer(
        armor: soldier.armor,
        strength: soldier.strength,
        intelligence: soldier.intelligence,
        speed: soldier.speed,
        luck: soldier.luck,
        vitality: soldier.vitality,
      ),
      baseline: IdentityAttributesContainer(
        armor: initial.armor,
        strength: initial.strength,
        intelligence: initial.intelligence,
        speed: initial.speed,
        luck: initial.luck,
        vitality: initial.vitality,
      ),
      pendingTotal: pendingTotal,
      pointsPerLevel: skillPointsPerLevel,
    );
  }
}

class SoldierInitialStats {
  const SoldierInitialStats({
    required this.armor,
    required this.strength,
    required this.intelligence,
    required this.speed,
    required this.luck,
    required this.vitality,
  });

  final int armor;
  final int strength;
  final int intelligence;
  final int speed;
  final int luck;
  final int vitality;
}
