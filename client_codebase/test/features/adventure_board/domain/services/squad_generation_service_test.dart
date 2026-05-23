import 'dart:math';

import 'package:firebase_auth_mocks/firebase_auth_mocks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest_monster.dart';
import 'package:scope/features/adventure_board/domain/services/squad_generation_service.dart';
import 'package:scope/features/monsters/domain/models/premade_monster.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/test_helpers.dart';

void main() {
  late SquadGenerationService service;
  late MockPremadeMonsterRepository monsterRepository;
  late MockAdventureQuestMonsterRepository questMonsterRepository;
  late List<AdventureQuestMonster> persisted;

  setUpAll(() {
    initTestEnvironment();
    CurrentUserService.testAuthOverride = MockFirebaseAuth(
      mockUser: MockUser(uid: 'test-user-id'),
      signedIn: true,
    );
    registerFallbackValue(_dummyMonster());
    registerFallbackValue(_dummyQuestMonster());
  });

  tearDownAll(() {
    CurrentUserService.testAuthOverride = null;
  });

  setUp(() {
    monsterRepository = MockPremadeMonsterRepository();
    questMonsterRepository = MockAdventureQuestMonsterRepository();
    persisted = [];

    service = SquadGenerationService(
      monsterRepository,
      questMonsterRepository,
    );

    when(() => monsterRepository.getSnapshot()).thenAnswer(
      (_) async => Success(_eligiblePool()),
    );
    when(() => questMonsterRepository.create(any())).thenAnswer((
      invocation,
    ) async {
      final monster =
          invocation.positionalArguments.first as AdventureQuestMonster;
      persisted.add(monster);
      return Success(monster);
    });
  });

  group('SquadGenerationService.generateMonstersForQuest - multiPhase', () {
    test(
      'produces exactly maxSoldiers regulars + 1 boss when maxSoldiers=2',
      () async {
        final result = await service.generateMonstersForQuest(
          questId: 'quest-1',
          avatarLevel: 10,
          tier: AdventureQuestTier.multiPhase,
          maxSoldiers: 2,
          random: Random(42),
        );

        expect(result, isA<Success<void>>());
        final regulars = persisted.where((m) => !m.isBoss).toList();
        final bosses = persisted.where((m) => m.isBoss).toList();
        expect(regulars, hasLength(2));
        expect(bosses, hasLength(1));
        expect(
          regulars.map((m) => m.position).toSet(),
          equals({0, 1}),
        );
        // boss position is just a stable row id, not a formation slot
        expect(bosses.single.position, 3);
      },
    );

    test(
      'produces exactly maxSoldiers regulars + 1 boss when maxSoldiers=3',
      () async {
        final result = await service.generateMonstersForQuest(
          questId: 'quest-2',
          avatarLevel: 10,
          tier: AdventureQuestTier.multiPhase,
          maxSoldiers: 3,
          random: Random(7),
        );

        expect(result, isA<Success<void>>());
        final regulars = persisted.where((m) => !m.isBoss).toList();
        final bosses = persisted.where((m) => m.isBoss).toList();
        expect(regulars, hasLength(3));
        expect(bosses, hasLength(1));
        expect(
          regulars.map((m) => m.position).toSet(),
          equals({0, 1, 2}),
        );
        expect(bosses.single.position, 3);
      },
    );
  });

  group('SquadGenerationService.generateMonstersForQuest - bossFightOnly', () {
    test(
      'produces a single boss at position 0 regardless of maxSoldiers',
      () async {
        final result = await service.generateMonstersForQuest(
          questId: 'quest-3',
          avatarLevel: 10,
          tier: AdventureQuestTier.bossFightOnly,
          maxSoldiers: 3,
          random: Random(1),
        );

        expect(result, isA<Success<void>>());
        expect(persisted, hasLength(1));
        expect(persisted.single.isBoss, isTrue);
        expect(persisted.single.position, 0);
      },
    );
  });
}

PremadeMonster _dummyMonster() =>
    _buildMonster('fallback', MonsterClassType.brawler);

AdventureQuestMonster _dummyQuestMonster() => AdventureQuestMonster(
  id: 'fallback',
  adventureQuestId: 'fallback',
  premadeMonsterId: 'fallback',
  userId: 'fallback',
  level: 1,
  position: 0,
);

PremadeMonster _buildMonster(String id, MonsterClassType monsterClass) {
  return PremadeMonster(
    id: id,
    name: 'Monster $id',
    description: '',
    monsterClass: monsterClass,
    armorWeight: 10,
    strengthWeight: 10,
    intelligenceWeight: 10,
    speedWeight: 10,
    luckWeight: 10,
    vitalityWeight: 10,
    imagePath: 'lib/app/assets/images/monsters/monster_$id.png',
    isDeleted: false,
  );
}

List<PremadeMonster> _eligiblePool() => [
  _buildMonster('m1', MonsterClassType.brawler),
  _buildMonster('m2', MonsterClassType.flying),
  _buildMonster('m3', MonsterClassType.magicalBeast),
  _buildMonster('m4', MonsterClassType.brawler),
  _buildMonster('m5', MonsterClassType.flying),
];
