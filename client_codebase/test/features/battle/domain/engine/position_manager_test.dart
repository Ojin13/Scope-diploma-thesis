import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/battle/domain/engine/position_manager.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/models/target_scope.dart';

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
  String id = 'unit-1',
  BattleUnitSide side = BattleUnitSide.enemy,
  FormationPosition position = FormationPosition.front,
  int currentHp = 50,
  int maxHp = 50,
}) {
  return BattleUnit(
    id: id,
    name: 'Test $id',
    imagePath: 'test.png',
    side: side,
    sourceType: BattleUnitType.soldier,
    baseStats: const BattleCombatStats(
      armor: 10,
      strength: 10,
      intelligence: 10,
      speed: 10,
      luck: 5,
      vitality: 10,
    ),
    combatSheet: _defaultCombatSheet,
    currentHp: currentHp,
    maxHp: maxHp,
    position: position,
    classAttackConfig: const ClassAttackConfig(),
  );
}

void main() {
  late PositionManager positionManager;

  setUp(() {
    positionManager = PositionManager();
  });

  group('getValidTargets', () {
    group('singleFrontOnly', () {
      test('returns only the front unit', () {
        final front = _createUnit(
          id: 'front',
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleFrontOnly,
          potentialTargets: [front, middle, back],
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'front');
      });

      test('middle and back are not targetable', () {
        final front = _createUnit(
          id: 'front',
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleFrontOnly,
          potentialTargets: [front, middle, back],
        );

        expect(targets.any((u) => u.id == 'middle'), isFalse);
        expect(targets.any((u) => u.id == 'back'), isFalse);
      });

      test('skips dead units', () {
        final deadFront = _createUnit(
          id: 'dead-front',
          currentHp: 0,
        );
        final aliveMiddle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleFrontOnly,
          potentialTargets: [deadFront, aliveMiddle],
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'middle');
      });

      test('returns empty list when no alive targets', () {
        final dead = _createUnit(
          id: 'dead',
          currentHp: 0,
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleFrontOnly,
          potentialTargets: [dead],
        );

        expect(targets, isEmpty);
      });
    });

    group('singleAny', () {
      test('returns all alive units regardless of position', () {
        final front = _createUnit(
          id: 'front',
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleAny,
          potentialTargets: [front, middle, back],
        );

        expect(targets, hasLength(3));
        expect(
          targets.map((u) => u.id),
          containsAll(['front', 'middle', 'back']),
        );
      });

      test('excludes dead units', () {
        final alive = _createUnit(
          id: 'alive',
        );
        final dead = _createUnit(
          id: 'dead',
          position: FormationPosition.back,
          currentHp: 0,
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleAny,
          potentialTargets: [alive, dead],
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'alive');
      });
    });

    group('allEnemies', () {
      test('returns all alive enemies', () {
        final front = _createUnit(
          id: 'front',
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.allEnemies,
          potentialTargets: [front, back],
        );

        expect(targets, hasLength(2));
      });

      test('excludes dead enemies', () {
        final alive = _createUnit(
          id: 'alive',
        );
        final dead = _createUnit(
          id: 'dead',
          position: FormationPosition.middle,
          currentHp: 0,
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.allEnemies,
          potentialTargets: [alive, dead],
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'alive');
      });
    });

    group('singleAlly (future)', () {
      test('returns only allies of the attacker', () {
        final ally1 = _createUnit(
          id: 'ally-1',
          side: BattleUnitSide.player,
        );
        final ally2 = _createUnit(
          id: 'ally-2',
          side: BattleUnitSide.player,
          position: FormationPosition.middle,
        );
        final enemy = _createUnit(
          id: 'enemy',
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleAlly,
          potentialTargets: [ally1, ally2, enemy],
        );

        expect(targets, hasLength(2));
        expect(targets.every((u) => u.side == BattleUnitSide.player), isTrue);
      });
    });

    group('allAllies (future)', () {
      test('returns only allies of the attacker', () {
        final ally = _createUnit(
          id: 'ally',
          side: BattleUnitSide.player,
          position: FormationPosition.back,
        );
        final enemy = _createUnit(
          id: 'enemy',
        );
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.allAllies,
          potentialTargets: [ally, enemy],
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'ally');
      });
    });

    group('selfOnly (future)', () {
      test('returns only the attacker', () {
        final other = _createUnit(id: 'other');
        final attacker = _createUnit(
          id: 'attacker',
          side: BattleUnitSide.player,
        );

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.selfOnly,
          potentialTargets: [other, attacker],
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'attacker');
      });
    });

    group('taunt reachability', () {
      test('singleFrontOnly forced to target front taunter', () {
        final taunter = _createUnit(
          id: 'taunter',
          side: BattleUnitSide.player,
        );
        final other = _createUnit(
          id: 'other',
          side: BattleUnitSide.player,
          position: FormationPosition.back,
        );
        final attacker = _createUnit(id: 'attacker');

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleFrontOnly,
          potentialTargets: [taunter, other],
          tauntTarget: taunter,
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'taunter');
      });

      test('singleFrontOnly ignores back-row taunter', () {
        final front = _createUnit(
          id: 'front',
          side: BattleUnitSide.player,
        );
        final taunter = _createUnit(
          id: 'taunter',
          side: BattleUnitSide.player,
          position: FormationPosition.back,
        );
        final attacker = _createUnit(id: 'attacker');

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleFrontOnly,
          potentialTargets: [front, taunter],
          tauntTarget: taunter,
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'front');
      });

      test('singleFrontOnly ignores middle-row taunter', () {
        final front = _createUnit(
          id: 'front',
          side: BattleUnitSide.player,
        );
        final taunter = _createUnit(
          id: 'taunter',
          side: BattleUnitSide.player,
          position: FormationPosition.middle,
        );
        final attacker = _createUnit(id: 'attacker');

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.singleFrontOnly,
          potentialTargets: [front, taunter],
          tauntTarget: taunter,
        );

        expect(targets, hasLength(1));
        expect(targets.first.id, 'front');
      });

      test(
        'singleAny always forced to target taunter regardless of position',
        () {
          final front = _createUnit(
            id: 'front',
            side: BattleUnitSide.player,
          );
          final taunter = _createUnit(
            id: 'taunter',
            side: BattleUnitSide.player,
            position: FormationPosition.back,
          );
          final attacker = _createUnit(id: 'attacker');

          final targets = positionManager.getValidTargets(
            attacker: attacker,
            targetScope: TargetScope.singleAny,
            potentialTargets: [front, taunter],
            tauntTarget: taunter,
          );

          expect(targets, hasLength(1));
          expect(targets.first.id, 'taunter');
        },
      );

      test('allEnemies unaffected by taunt', () {
        final front = _createUnit(
          id: 'front',
          side: BattleUnitSide.player,
        );
        final taunter = _createUnit(
          id: 'taunter',
          side: BattleUnitSide.player,
          position: FormationPosition.back,
        );
        final attacker = _createUnit(id: 'attacker');

        final targets = positionManager.getValidTargets(
          attacker: attacker,
          targetScope: TargetScope.allEnemies,
          potentialTargets: [front, taunter],
          tauntTarget: taunter,
        );

        expect(targets, hasLength(2));
      });
    });
  });

  group('compressFormation', () {
    group('3→2 alive (pack into front+middle)', () {
      test('front dies - middle→front, back→middle', () {
        final front = _createUnit(
          id: 'front',
          currentHp: 0,
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
        );

        final shifts = positionManager.compressFormation(
          [front, middle, back],
          front,
        );

        expect(shifts, {
          'middle': FormationPosition.front,
          'back': FormationPosition.middle,
        });
      });

      test('middle dies - front stays, back→middle', () {
        final front = _createUnit(
          id: 'front',
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
          currentHp: 0,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
        );

        final shifts = positionManager.compressFormation(
          [front, middle, back],
          middle,
        );

        expect(shifts, {'back': FormationPosition.middle});
      });

      test('back dies - front stays, middle stays (already front+middle)', () {
        final front = _createUnit(
          id: 'front',
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
          currentHp: 0,
        );

        final shifts = positionManager.compressFormation(
          [front, middle, back],
          back,
        );

        expect(shifts, isEmpty);
      });
    });

    group('single survivor', () {
      test('middle survivor moves to front', () {
        final front = _createUnit(
          id: 'front',
          currentHp: 0,
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
          currentHp: 0,
        );

        final shifts = positionManager.compressFormation(
          [front, middle, back],
          back,
        );

        expect(shifts, {'middle': FormationPosition.front});
      });

      test('back survivor moves to front', () {
        final front = _createUnit(
          id: 'front',
          currentHp: 0,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
        );

        final shifts = positionManager.compressFormation(
          [front, back],
          front,
        );

        expect(shifts, {'back': FormationPosition.front});
      });

      test('front survivor already at front - no shift', () {
        final front = _createUnit(
          id: 'front',
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
          currentHp: 0,
        );

        final shifts = positionManager.compressFormation(
          [front, middle],
          middle,
        );

        expect(shifts, isEmpty);
      });
    });

    group('0 alive', () {
      test('all dead - no shifts', () {
        final front = _createUnit(
          id: 'front',
          currentHp: 0,
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
          currentHp: 0,
        );

        final shifts = positionManager.compressFormation(
          [front, back],
          back,
        );

        expect(shifts, isEmpty);
      });
    });

    group('two-unit teams', () {
      test('front+middle, front dies - middle moves to front', () {
        final front = _createUnit(
          id: 'front',
          currentHp: 0,
        );
        final middle = _createUnit(
          id: 'middle',
          position: FormationPosition.middle,
        );

        final shifts = positionManager.compressFormation(
          [front, middle],
          front,
        );

        expect(shifts, {'middle': FormationPosition.front});
      });

      test('front+back, back dies - front stays front', () {
        final front = _createUnit(
          id: 'front',
        );
        final back = _createUnit(
          id: 'back',
          position: FormationPosition.back,
          currentHp: 0,
        );

        final shifts = positionManager.compressFormation(
          [front, back],
          back,
        );

        expect(shifts, isEmpty);
      });
    });
  });

  group('unitAtPosition', () {
    test('finds alive unit at specified position', () {
      final front = _createUnit(
        id: 'front',
      );
      final back = _createUnit(
        id: 'back',
        position: FormationPosition.back,
      );

      final result = positionManager.unitAtPosition(
        [front, back],
        FormationPosition.front,
      );

      expect(result, isNotNull);
      expect(result!.id, 'front');
    });

    test('returns null for empty position', () {
      final front = _createUnit(
        id: 'front',
      );

      final result = positionManager.unitAtPosition(
        [front],
        FormationPosition.middle,
      );

      expect(result, isNull);
    });

    test('returns null for dead unit at position', () {
      final deadFront = _createUnit(
        id: 'front',
        currentHp: 0,
      );

      final result = positionManager.unitAtPosition(
        [deadFront],
        FormationPosition.front,
      );

      expect(result, isNull);
    });

    test('returns null when list is empty', () {
      final result = positionManager.unitAtPosition(
        [],
        FormationPosition.front,
      );

      expect(result, isNull);
    });
  });

  group('FormationPosition.isAdjacentTo', () {
    test('front and middle are adjacent', () {
      expect(
        FormationPosition.front.isAdjacentTo(FormationPosition.middle),
        isTrue,
      );
      expect(
        FormationPosition.middle.isAdjacentTo(FormationPosition.front),
        isTrue,
      );
    });

    test('middle and back are adjacent', () {
      expect(
        FormationPosition.middle.isAdjacentTo(FormationPosition.back),
        isTrue,
      );
      expect(
        FormationPosition.back.isAdjacentTo(FormationPosition.middle),
        isTrue,
      );
    });

    test('front and back are NOT adjacent', () {
      expect(
        FormationPosition.front.isAdjacentTo(FormationPosition.back),
        isFalse,
      );
      expect(
        FormationPosition.back.isAdjacentTo(FormationPosition.front),
        isFalse,
      );
    });

    test('same position is NOT adjacent', () {
      expect(
        FormationPosition.front.isAdjacentTo(FormationPosition.front),
        isFalse,
      );
      expect(
        FormationPosition.middle.isAdjacentTo(FormationPosition.middle),
        isFalse,
      );
      expect(
        FormationPosition.back.isAdjacentTo(FormationPosition.back),
        isFalse,
      );
    });
  });

  group('getValidSwapTargets', () {
    test('front can swap with middle', () {
      final front = _createUnit(
        id: 'front',
        side: BattleUnitSide.player,
      );
      final middle = _createUnit(
        id: 'middle',
        side: BattleUnitSide.player,
        position: FormationPosition.middle,
      );

      final targets = positionManager.getValidSwapTargets(
        unit: front,
        sideUnits: [front, middle],
      );

      expect(targets, hasLength(1));
      expect(targets.first.id, 'middle');
    });

    test('middle can swap with front and back', () {
      final front = _createUnit(
        id: 'front',
        side: BattleUnitSide.player,
      );
      final middle = _createUnit(
        id: 'middle',
        side: BattleUnitSide.player,
        position: FormationPosition.middle,
      );
      final back = _createUnit(
        id: 'back',
        side: BattleUnitSide.player,
        position: FormationPosition.back,
      );

      final targets = positionManager.getValidSwapTargets(
        unit: middle,
        sideUnits: [front, middle, back],
      );

      expect(targets, hasLength(2));
      expect(targets.map((u) => u.id), containsAll(['front', 'back']));
    });

    test('back can swap with middle', () {
      final middle = _createUnit(
        id: 'middle',
        side: BattleUnitSide.player,
        position: FormationPosition.middle,
      );
      final back = _createUnit(
        id: 'back',
        side: BattleUnitSide.player,
        position: FormationPosition.back,
      );

      final targets = positionManager.getValidSwapTargets(
        unit: back,
        sideUnits: [middle, back],
      );

      expect(targets, hasLength(1));
      expect(targets.first.id, 'middle');
    });

    test('front can swap with back when they are the only 2 alive', () {
      final front = _createUnit(
        id: 'front',
        side: BattleUnitSide.player,
      );
      final back = _createUnit(
        id: 'back',
        side: BattleUnitSide.player,
        position: FormationPosition.back,
      );

      final targets = positionManager.getValidSwapTargets(
        unit: front,
        sideUnits: [front, back],
      );

      expect(targets, hasLength(1));
      expect(targets.first.id, 'back');
    });

    test('cannot swap with dead unit', () {
      final front = _createUnit(
        id: 'front',
        side: BattleUnitSide.player,
      );
      final deadMiddle = _createUnit(
        id: 'middle',
        side: BattleUnitSide.player,
        position: FormationPosition.middle,
        currentHp: 0,
      );

      final targets = positionManager.getValidSwapTargets(
        unit: front,
        sideUnits: [front, deadMiddle],
      );

      expect(targets, isEmpty);
    });

    test('cannot swap with self', () {
      final front = _createUnit(
        id: 'front',
        side: BattleUnitSide.player,
      );

      final targets = positionManager.getValidSwapTargets(
        unit: front,
        sideUnits: [front],
      );

      expect(targets, isEmpty);
    });

    test('enemy unit returns empty', () {
      final enemy = _createUnit(
        id: 'enemy',
      );
      final allyEnemy = _createUnit(
        id: 'ally-enemy',
        position: FormationPosition.middle,
      );

      final targets = positionManager.getValidSwapTargets(
        unit: enemy,
        sideUnits: [enemy, allyEnemy],
      );

      expect(targets, isEmpty);
    });

    test('solo unit returns empty', () {
      final solo = _createUnit(
        id: 'solo',
        side: BattleUnitSide.player,
      );

      final targets = positionManager.getValidSwapTargets(
        unit: solo,
        sideUnits: [solo],
      );

      expect(targets, isEmpty);
    });
  });
}
