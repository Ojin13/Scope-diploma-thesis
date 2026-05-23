import 'package:scope/features/battle/domain/models/battle_unit.dart';

// Phase of the battle state machine. The engine tracks this enum to govern what operations
// are valid. The Bloc reads it to determine what UI to show.
enum BattlePhase {
  // Engine initialized, not yet started.
  setup,

  // Processing turn-start effects (EffectSystem).
  turnStart,

  // Player's turn - waiting for input.
  awaitingAction,

  // Engine is resolving an action.
  actionExecution,

  // Post-action processing.
  turnEnd,

  // Auto-battle: avatar vs boss (simplified).
  bossPhase,

  // Player won.
  victory,

  // Player lost.
  defeat,
}

class BattleState {
  BattleState({
    required this.phase,
    required this.units,
    required this.playerUnitIds,
    required this.enemyUnitIds,
    this.activeUnitId,
    this.turnsTaken = 0,
    this.totalTicksElapsed = 0.0,
  });

  final BattlePhase phase;

  final Map<String, BattleUnit> units;

  final List<String> playerUnitIds;

  final List<String> enemyUnitIds;

  final String? activeUnitId;

  final int turnsTaken;

  // Global tick counter - total ticks elapsed since battle start.
  final double totalTicksElapsed;

  List<BattleUnit> get playerUnits =>
      playerUnitIds.map((id) => units[id]!).toList();

  List<BattleUnit> get enemyUnits =>
      enemyUnitIds.map((id) => units[id]!).toList();

  BattleUnit? get activeUnit =>
      activeUnitId != null ? units[activeUnitId] : null;

  List<BattleUnit> get alivePlayerUnits =>
      playerUnitIds.map((id) => units[id]!).where((u) => u.isAlive).toList();

  List<BattleUnit> get aliveEnemyUnits =>
      enemyUnitIds.map((id) => units[id]!).where((u) => u.isAlive).toList();

  // Whether it's currently a player unit's turn.
  bool get isPlayerTurn => activeUnit?.isPlayer ?? false;

  BattleState withUpdatedUnit(BattleUnit unit) {
    return BattleState(
      phase: phase,
      units: {...units, unit.id: unit},
      playerUnitIds: playerUnitIds,
      enemyUnitIds: enemyUnitIds,
      activeUnitId: activeUnitId,
      turnsTaken: turnsTaken,
      totalTicksElapsed: totalTicksElapsed,
    );
  }

  BattleState copyWith({
    BattlePhase? phase,
    Map<String, BattleUnit>? units,
    List<String>? playerUnitIds,
    List<String>? enemyUnitIds,
    String? activeUnitId,
    bool clearActiveUnitId = false,
    int? turnsTaken,
    double? totalTicksElapsed,
  }) {
    return BattleState(
      phase: phase ?? this.phase,
      units: units ?? this.units,
      playerUnitIds: playerUnitIds ?? this.playerUnitIds,
      enemyUnitIds: enemyUnitIds ?? this.enemyUnitIds,
      activeUnitId: clearActiveUnitId
          ? null
          : (activeUnitId ?? this.activeUnitId),
      turnsTaken: turnsTaken ?? this.turnsTaken,
      totalTicksElapsed: totalTicksElapsed ?? this.totalTicksElapsed,
    );
  }
}
