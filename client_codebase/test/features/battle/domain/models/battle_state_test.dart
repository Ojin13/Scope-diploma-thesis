import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';

const _defaultCombatSheet = CombatSheet(
  attackPower: 100,
  magicPower: 50,
  armorRating: 80,
  magicDefenseRating: 25,
  maxHp: 500,
  speedRating: 60,
  critChance: 0.1,
  dodgeChance: 0.05,
);

BattleUnit _createUnit({
  required String id,
  BattleUnitSide side = BattleUnitSide.player,
  int currentHp = 50,
  FormationPosition position = FormationPosition.front,
}) {
  return BattleUnit(
    id: id,
    name: 'Unit $id',
    imagePath: 'test.png',
    side: side,
    sourceType: side == BattleUnitSide.player
        ? BattleUnitType.soldier
        : BattleUnitType.monster,
    baseStats: const BattleCombatStats(
      armor: 10,
      strength: 15,
      intelligence: 8,
      speed: 12,
      luck: 5,
      vitality: 20,
    ),
    combatSheet: _defaultCombatSheet,
    currentHp: currentHp,
    maxHp: 50,
    position: position,
    classAttackConfig: const ClassAttackConfig(),
  );
}

BattleState _createState({
  required List<BattleUnit> playerUnits,
  required List<BattleUnit> enemyUnits,
  String? activeUnitId,
  BattlePhase phase = BattlePhase.awaitingAction,
  int turnsTaken = 0,
}) {
  final allUnits = [...playerUnits, ...enemyUnits];
  return BattleState(
    phase: phase,
    units: {for (final u in allUnits) u.id: u},
    playerUnitIds: playerUnits.map((u) => u.id).toList(),
    enemyUnitIds: enemyUnits.map((u) => u.id).toList(),
    activeUnitId: activeUnitId,
    turnsTaken: turnsTaken,
  );
}

void main() {
  group('BattleState', () {
    group('activeUnit', () {
      test('returns correct unit from activeUnitId', () {
        final player = _createUnit(id: 'p1');
        final enemy = _createUnit(id: 'e1', side: BattleUnitSide.enemy);

        final state = _createState(
          playerUnits: [player],
          enemyUnits: [enemy],
          activeUnitId: 'p1',
        );

        expect(state.activeUnit?.id, 'p1');
      });

      test('returns enemy unit when activeUnitId is enemy', () {
        final player = _createUnit(id: 'p1');
        final enemy = _createUnit(id: 'e1', side: BattleUnitSide.enemy);

        final state = _createState(
          playerUnits: [player],
          enemyUnits: [enemy],
          activeUnitId: 'e1',
          phase: BattlePhase.actionExecution,
        );

        expect(state.activeUnit?.id, 'e1');
      });

      test('returns null when activeUnitId is null', () {
        final state = _createState(
          playerUnits: [],
          enemyUnits: [],
          phase: BattlePhase.setup,
        );

        expect(state.activeUnit, isNull);
      });
    });

    group('alivePlayerUnits', () {
      test('filters out dead units', () {
        final alive = _createUnit(id: 'p1', currentHp: 30);
        final dead = _createUnit(id: 'p2', currentHp: 0);

        final state = _createState(
          playerUnits: [alive, dead],
          enemyUnits: [],
        );

        expect(state.alivePlayerUnits, hasLength(1));
        expect(state.alivePlayerUnits.first.id, 'p1');
      });
    });

    group('aliveEnemyUnits', () {
      test('filters out dead units', () {
        final alive = _createUnit(
          id: 'e1',
          side: BattleUnitSide.enemy,
          currentHp: 30,
        );
        final dead = _createUnit(
          id: 'e2',
          side: BattleUnitSide.enemy,
          currentHp: 0,
        );

        final state = _createState(
          playerUnits: [],
          enemyUnits: [alive, dead],
          phase: BattlePhase.actionExecution,
        );

        expect(state.aliveEnemyUnits, hasLength(1));
        expect(state.aliveEnemyUnits.first.id, 'e1');
      });
    });

    group('isPlayerTurn', () {
      test('returns true when active unit is player', () {
        final player = _createUnit(id: 'p1');

        final state = _createState(
          playerUnits: [player],
          enemyUnits: [],
          activeUnitId: 'p1',
        );

        expect(state.isPlayerTurn, isTrue);
      });

      test('returns false when active unit is enemy', () {
        final enemy = _createUnit(id: 'e1', side: BattleUnitSide.enemy);

        final state = _createState(
          playerUnits: [],
          enemyUnits: [enemy],
          activeUnitId: 'e1',
          phase: BattlePhase.actionExecution,
        );

        expect(state.isPlayerTurn, isFalse);
      });

      test('returns false when no active unit', () {
        final state = _createState(
          playerUnits: [],
          enemyUnits: [],
          phase: BattlePhase.setup,
        );

        expect(state.isPlayerTurn, isFalse);
      });
    });

    group('withUpdatedUnit', () {
      test('replaces unit in registry', () {
        final player = _createUnit(id: 'p1');
        final state = _createState(
          playerUnits: [player],
          enemyUnits: [],
        );

        final updatedPlayer = player.copyWith(currentHp: 30);
        final newState = state.withUpdatedUnit(updatedPlayer);

        expect(newState.units['p1']!.currentHp, 30);
        expect(state.units['p1']!.currentHp, 50);
      });

      test('preserves other units', () {
        final player = _createUnit(id: 'p1');
        final enemy = _createUnit(id: 'e1', side: BattleUnitSide.enemy);
        final state = _createState(
          playerUnits: [player],
          enemyUnits: [enemy],
        );

        final updatedPlayer = player.copyWith(currentHp: 10);
        final newState = state.withUpdatedUnit(updatedPlayer);

        expect(newState.units['e1']!.currentHp, 50);
      });

      test('convenience getters reflect updated unit', () {
        final player = _createUnit(id: 'p1');
        final state = _createState(
          playerUnits: [player],
          enemyUnits: [],
        );

        final dead = player.copyWith(currentHp: 0);
        final newState = state.withUpdatedUnit(dead);

        expect(newState.alivePlayerUnits, isEmpty);
        expect(newState.playerUnits.first.currentHp, 0);
      });
    });

    group('copyWith', () {
      test('updates phase', () {
        final state = _createState(
          playerUnits: [],
          enemyUnits: [],
          phase: BattlePhase.setup,
        );

        final updated = state.copyWith(phase: BattlePhase.turnStart);
        expect(updated.phase, BattlePhase.turnStart);
        expect(state.phase, BattlePhase.setup);
      });

      test('updates turnsTaken', () {
        final state = _createState(
          playerUnits: [],
          enemyUnits: [],
        );

        final updated = state.copyWith(turnsTaken: 5);
        expect(updated.turnsTaken, 5);
        expect(state.turnsTaken, 0);
      });

      test('updates activeUnitId', () {
        final player = _createUnit(id: 'p1');
        final state = _createState(
          playerUnits: [player],
          enemyUnits: [],
        );

        final updated = state.copyWith(activeUnitId: 'p1');
        expect(updated.activeUnitId, 'p1');
        expect(state.activeUnitId, isNull);
      });

      test('preserves unspecified fields', () {
        final player = _createUnit(id: 'p1');
        final state = _createState(
          playerUnits: [player],
          enemyUnits: [],
          turnsTaken: 3,
        );

        final updated = state.copyWith(phase: BattlePhase.victory);

        expect(updated.turnsTaken, 3);
        expect(updated.playerUnitIds, ['p1']);
        expect(updated.units['p1']!.id, 'p1');
      });
    });
  });
}
