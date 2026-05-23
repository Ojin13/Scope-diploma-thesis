import 'package:scope/features/battle/domain/models/ai_strategy.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_constants.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/status_effect.dart';
import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

class BattleUnit {
  BattleUnit({
    required this.id,
    required this.name,
    required this.imagePath,
    required this.side,
    required this.sourceType,
    required this.baseStats,
    required this.combatSheet,
    required this.currentHp,
    required this.maxHp,
    required this.position,
    required this.classAttackConfig,
    this.aiStrategy,
    this.sourceEntityId,
    this.soldierClassType,
    this.avatarClass,
    this.level,
    this.activeEffects = const [],
    this.skillIds = const [],
    this.skillCooldownTurns = const {},
    this.currentCharges = 0,
    this.maxCharges = BattleConstants.maxCharges,
    this.ticksRemaining = 0.0,
    this.lastActionSkillId,
  });

  final String id;

  final String name;

  final String imagePath;

  final BattleUnitSide side;

  final BattleUnitType sourceType;

  final BattleCombatStats baseStats;

  final CombatSheet combatSheet;

  final ClassAttackConfig classAttackConfig;

  final int currentHp;

  final int maxHp;

  final FormationPosition position;

  // Whether this unit is still alive. Derived from currentHp.
  bool get isAlive => currentHp > 0;

  final List<ActiveEffect> activeEffects;

  final List<String> skillIds;

  final Map<String, int> skillCooldownTurns;

  final int currentCharges;

  final int maxCharges;

  // Ticks remaining until this unit's next turn (CTB system). Uses double precision to avoid
  // accumulated rounding errors that would cause unstable turn ordering in the timeline
  // preview.
  final double ticksRemaining;

  final String? lastActionSkillId;

  // Whether this unit has enough charges to pay the given cost.
  bool hasEnoughCharges(int cost) => currentCharges >= cost;

  final AIStrategy? aiStrategy;

  // Reference back to source entity (habitId for soldiers, monsterId for monsters). Used by
  // ApplyBattleRewardsUseCase for post-battle mapping.
  final String? sourceEntityId;

  final SoldierClassType? soldierClassType;

  final AvatarClass? avatarClass;

  final int? level;

  // Create a new BattleUnit with updated combat state fields. Identity fields (id, name, side,
  // etc.) are always inherited. Only combat-mutable fields can be overridden.
  BattleUnit copyWith({
    int? currentHp,
    int? maxHp,
    CombatSheet? combatSheet,
    FormationPosition? position,
    List<ActiveEffect>? activeEffects,
    List<String>? skillIds,
    Map<String, int>? skillCooldownTurns,
    int? currentCharges,
    int? maxCharges,
    double? ticksRemaining,
    String? lastActionSkillId,
  }) {
    return BattleUnit(
      id: id,
      name: name,
      imagePath: imagePath,
      side: side,
      sourceType: sourceType,
      baseStats: baseStats,
      combatSheet: combatSheet ?? this.combatSheet,
      currentHp: currentHp ?? this.currentHp,
      maxHp: maxHp ?? this.maxHp,
      position: position ?? this.position,
      classAttackConfig: classAttackConfig,
      aiStrategy: aiStrategy,
      sourceEntityId: sourceEntityId,
      soldierClassType: soldierClassType,
      avatarClass: avatarClass,
      level: level,
      activeEffects: activeEffects ?? this.activeEffects,
      skillIds: skillIds ?? this.skillIds,
      skillCooldownTurns: skillCooldownTurns ?? this.skillCooldownTurns,
      currentCharges: currentCharges ?? this.currentCharges,
      maxCharges: maxCharges ?? this.maxCharges,
      ticksRemaining: ticksRemaining ?? this.ticksRemaining,
      lastActionSkillId: lastActionSkillId ?? this.lastActionSkillId,
    );
  }
}

enum BattleUnitSide { player, enemy }

// Behavior and side conveniences for BattleUnit. Replaces scattered unit.side ==
// BattleUnitSide.player comparisons in the engine with intent-named getters, making the
// asymmetries between player and enemy units explicit and co-located.
extension BattleUnitSideRules on BattleUnit {
  // Whether the unit is on the player-controlled side.
  bool get isPlayer => side == BattleUnitSide.player;

  // Whether the unit is on the enemy side.
  bool get isEnemy => side == BattleUnitSide.enemy;

  // Player units spend charges to cast skills; enemy units cast for free (cost-bearing skills
  // are blocked entirely in the executor).
  bool get canSpendCharges => isPlayer;

  // Only player units gain charges at turn start.
  bool get gainsTurnStartCharges => isPlayer;

  // Only player units gain the post-action +1 charge bonus.
  bool get gainsPostActionCharges => isPlayer;

  // Player units await input from the user; enemy units delegate to their aiStrategy during
  // the engine's turn loop.
  bool get isAIControlled => isEnemy;
}

enum BattleUnitType { soldier, monster, avatar }
