import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/skill_registry.dart';
import 'package:scope/features/battle/domain/services/combat_sheet_service.dart';
import 'package:scope/features/battle/domain/services/equipment_stats_aggregator.dart';
import 'package:scope/features/battle/domain/services/real_life_stat_zone_service.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/services/experience_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/uuid_util.dart';

@injectable
class AvatarUnitFactory {
  AvatarUnitFactory(
    this._combatSheetService,
    this._equipmentRepository,
    this._equipmentStatsAggregator,
  );

  final CombatSheetService _combatSheetService;
  final EquipmentRepository _equipmentRepository;
  final EquipmentStatsAggregator _equipmentStatsAggregator;

  // Create the avatar battle unit for the boss phase from AppUser stats. Loads equipment from
  // EquipmentRepository, aggregates class base stats + equipment into a UnitBaseline, derives
  // the combat sheet, and applies real-life stat zone modifiers.
  Future<BattleUnit> createFromUser({
    required AppUser user,
    required int level,
    RealLifeStats? realLifeStats,
  }) async {
    final identityAttributes = BattleCombatStats(
      armor: user.armor,
      strength: user.strength,
      intelligence: user.intelligence,
      speed: user.speed,
      luck: user.luck,
      vitality: user.vitality,
    );

    final equippedItems = await _loadEquippedItems();
    final avatarBaseline = _equipmentStatsAggregator.aggregate(
      avatarClass: user.avatarClass!,
      equippedItems: equippedItems,
    );

    var combatSheet = _combatSheetService.derive(
      baseline: avatarBaseline,
      identityAttributes: identityAttributes,
    );

    if (realLifeStats != null) {
      combatSheet = RealLifeStatZoneService.applyZoneModifiers(
        combatSheet: combatSheet,
        realLifeStats: realLifeStats,
      );
    }

    return BattleUnit(
      id: createUuid(),
      name: user.userName,
      imagePath:
          user.profilePictureFilename ??
          user.avatarClass?.defaultProfileAssetPath ??
          '',
      side: BattleUnitSide.player,
      sourceType: BattleUnitType.avatar,
      baseStats: identityAttributes,
      combatSheet: combatSheet,
      currentHp: combatSheet.maxHp,
      maxHp: combatSheet.maxHp,
      position: FormationPosition.front,
      classAttackConfig: ClassAttackConfig.avatarAttacks[user.avatarClass!]!,
      avatarClass: user.avatarClass,
      sourceEntityId: user.id,
      level: level,
      skillIds: [
        SkillRegistry.avatarBasicAttackByClass[user.avatarClass!]!.id,
      ],
    );
  }

  // Create the opponent's avatar battle unit from their UserEquipmentProfile. Similar to
  // createFromUser but uses pre-fetched profile data instead of loading from local
  // repositories.
  BattleUnit createFromOpponent({
    required UserEquipmentProfile profile,
  }) {
    final identityAttributes = BattleCombatStats(
      armor: profile.armor,
      strength: profile.strength,
      intelligence: profile.intelligence,
      speed: profile.speed,
      luck: profile.luck,
      vitality: profile.vitality,
    );

    final avatarBaseline = _equipmentStatsAggregator.aggregate(
      avatarClass: profile.avatarClass!,
      equippedItems: profile.equippedItems,
    );

    final level = ExperienceService.calculateLevelFromExperience(
      profile.expAmount,
    );

    var combatSheet = _combatSheetService.derive(
      baseline: avatarBaseline,
      identityAttributes: identityAttributes,
    );

    final realLifeStats = RealLifeStats(
      strength: profile.realLifeStrength,
      intelligence: profile.realLifeIntelligence,
      social: profile.realLifeSocial,
      vitality: profile.realLifeVitality,
      clarity: profile.realLifeClarity,
      charisma: profile.realLifeCharisma,
      willpower: profile.realLifeWillpower,
    );
    combatSheet = RealLifeStatZoneService.applyZoneModifiers(
      combatSheet: combatSheet,
      realLifeStats: realLifeStats,
    );

    return BattleUnit(
      id: createUuid(),
      name: profile.userName,
      imagePath:
          profile.profilePictureFilename ??
          profile.avatarClass?.defaultProfileAssetPath ??
          '',
      side: BattleUnitSide.enemy,
      sourceType: BattleUnitType.avatar,
      baseStats: identityAttributes,
      combatSheet: combatSheet,
      currentHp: combatSheet.maxHp,
      maxHp: combatSheet.maxHp,
      position: FormationPosition.front,
      classAttackConfig: ClassAttackConfig.avatarAttacks[profile.avatarClass!]!,
      avatarClass: profile.avatarClass,
      sourceEntityId: profile.id,
      level: level,
      skillIds: [
        SkillRegistry.avatarBasicAttackByClass[profile.avatarClass!]!.id,
      ],
    );
  }

  // Loads the player's current equipped items, returning an empty list on failure so the
  // avatar still functions (with class base stats only).
  Future<List<EquippedItem>> _loadEquippedItems() async {
    final result = await _equipmentRepository.getHydratedLoadoutSync();
    final items = result.getValue();
    if (items == null) {
      LoggerService.logWarning(
        'Failed to load equipped items for avatar - using class base only',
      );
      return [];
    }
    return items;
  }
}
