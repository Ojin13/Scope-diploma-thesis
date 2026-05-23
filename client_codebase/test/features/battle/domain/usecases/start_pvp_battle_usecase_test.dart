import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/battle/domain/models/battle_combat_stats.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/class_attack_config.dart';
import 'package:scope/features/battle/domain/models/combat_sheet.dart';
import 'package:scope/features/battle/domain/models/formation_position.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_pvp_battle_usecase.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../helpers/builders/app_user_builder.dart';
import '../../../../helpers/mocks.dart';

void main() {
  late StartPvpBattleUseCase useCase;
  late MockAuthRepository mockAuthRepository;
  late MockUserRepository mockUserRepository;
  late MockBattleRealLifeStatsService mockBattleRealLifeStatsService;
  late MockBattleSetupService mockBattleSetupService;

  final testUser = AppUserBuilder()
      .withId('player-id')
      .withUserName('Player')
      .withAvatarClass(AvatarClass.knight)
      .withCreatedAt(DateTime(2025, 6, 15))
      .build();

  const testOpponent = UserEquipmentProfile(
    id: 'opponent-id',
    userName: 'Opponent',
    expAmount: 500,
    avatarClass: AvatarClass.wizard,
    armor: 10,
    strength: 15,
    intelligence: 20,
    speed: 12,
    luck: 8,
    vitality: 14,
    realLifeStrength: 60,
    realLifeIntelligence: 70,
    realLifeSocial: 55,
    realLifeVitality: 65,
  );

  BattleUnit createBattleUnit({
    String id = 'unit-1',
    BattleUnitSide side = BattleUnitSide.player,
  }) {
    return BattleUnit(
      id: id,
      name: side == BattleUnitSide.player ? 'Player' : 'Opponent',
      imagePath: '',
      side: side,
      sourceType: BattleUnitType.avatar,
      baseStats: const BattleCombatStats(
        armor: 10,
        strength: 15,
        intelligence: 5,
        speed: 8,
        luck: 6,
        vitality: 10,
      ),
      combatSheet: const CombatSheet(
        attackPower: 100,
        magicPower: 50,
        armorRating: 80,
        magicDefenseRating: 25,
        maxHp: 500,
        speedRating: 60,
        critChance: 0.1,
        dodgeChance: 0.05,
      ),
      currentHp: 500,
      maxHp: 500,
      position: FormationPosition.front,
      classAttackConfig: const ClassAttackConfig(),
    );
  }

  setUpAll(() {
    registerFallbackValue(testOpponent);
    registerFallbackValue(testUser);
    registerFallbackValue(
      RealLifeStats(
        strength: 50,
        intelligence: 50,
        social: 50,
        vitality: 50,
        clarity: 50,
        charisma: 50,
        willpower: 50,
      ),
    );
  });

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockUserRepository = MockUserRepository();
    mockBattleRealLifeStatsService = MockBattleRealLifeStatsService();
    mockBattleSetupService = MockBattleSetupService();

    useCase = StartPvpBattleUseCase(
      mockAuthRepository,
      mockUserRepository,
      mockBattleRealLifeStatsService,
      mockBattleSetupService,
    );

    when(
      () => mockAuthRepository.getCurrentUserIdOrThrow(),
    ).thenReturn('player-id');

    when(
      () => mockUserRepository.getById('player-id'),
    ).thenAnswer((_) async => Success(testUser));

    when(
      () => mockBattleRealLifeStatsService.computeFromRepositories(
        registrationDate: any(named: 'registrationDate'),
      ),
    ).thenAnswer((_) async => null);

    when(
      () => mockBattleSetupService.createAvatarFromUser(
        user: any(named: 'user'),
        level: any(named: 'level'),
        realLifeStats: any(named: 'realLifeStats'),
      ),
    ).thenAnswer((_) async => createBattleUnit());

    when(
      () => mockBattleSetupService.createAvatarFromOpponent(
        profile: any(named: 'profile'),
      ),
    ).thenReturn(
      createBattleUnit(id: 'opponent-unit', side: BattleUnitSide.enemy),
    );
  });

  group('success path', () {
    test('returns Success with both player and opponent avatars', () async {
      final result = await useCase.call(testOpponent);

      expect(result, isA<Success<PvpBattleSetup>>());
      switch (result) {
        case Success(value: final setup):
          expect(setup.playerAvatar.side, BattleUnitSide.player);
          expect(setup.opponentAvatar.side, BattleUnitSide.enemy);
        case Failure():
          fail('Expected Success but got Failure');
      }
    });

    test('passes current user to createAvatarFromUser', () async {
      await useCase.call(testOpponent);

      verify(
        () => mockBattleSetupService.createAvatarFromUser(
          user: testUser,
          level: any(named: 'level'),
          realLifeStats: any(named: 'realLifeStats'),
        ),
      ).called(1);
    });

    test('passes opponent profile to createAvatarFromOpponent', () async {
      await useCase.call(testOpponent);

      verify(
        () => mockBattleSetupService.createAvatarFromOpponent(
          profile: testOpponent,
        ),
      ).called(1);
    });

    test(
      'computes real-life stats and passes to createAvatarFromUser',
      () async {
        final stats = RealLifeStats(
          strength: 70,
          intelligence: 60,
          social: 50,
          vitality: 80,
          clarity: 50,
          charisma: 50,
          willpower: 50,
        );
        when(
          () => mockBattleRealLifeStatsService.computeFromRepositories(
            registrationDate: any(named: 'registrationDate'),
          ),
        ).thenAnswer((_) async => stats);

        await useCase.call(testOpponent);

        verify(
          () => mockBattleSetupService.createAvatarFromUser(
            user: testUser,
            level: any(named: 'level'),
            realLifeStats: stats,
          ),
        ).called(1);
      },
    );

    test(
      'succeeds with null realLifeStats when stats computation fails',
      () async {
        when(
          () => mockBattleRealLifeStatsService.computeFromRepositories(
            registrationDate: any(named: 'registrationDate'),
          ),
        ).thenAnswer((_) async => null);

        final result = await useCase.call(testOpponent);

        expect(result, isA<Success<PvpBattleSetup>>());

        verify(
          () => mockBattleSetupService.createAvatarFromUser(
            user: testUser,
            level: any(named: 'level'),
          ),
        ).called(1);
      },
    );
  });

  group('failure paths', () {
    test('returns Failure when current user not found', () async {
      when(
        () => mockUserRepository.getById('player-id'),
      ).thenAnswer((_) async => const Failure('Not found'));

      final result = await useCase.call(testOpponent);

      expect(result, isA<Failure<PvpBattleSetup>>());
    });

    test('returns Failure when current user has no avatar class', () async {
      final noClassUser = AppUser(
        id: 'player-id',
        userName: 'Player',
        isAnonymous: false,
        email: 'test@example.com',
        isDeleted: false,
        goldAmount: 100,
        expAmount: 0,
      );

      when(
        () => mockUserRepository.getById('player-id'),
      ).thenAnswer((_) async => Success(noClassUser));

      final result = await useCase.call(testOpponent);

      expect(result, isA<Failure<PvpBattleSetup>>());
    });

    test('returns Failure when opponent has no avatar class', () async {
      const opponentNoClass = UserEquipmentProfile(
        id: 'opponent-id',
        userName: 'Opponent',
        expAmount: 500,
      );

      final result = await useCase.call(opponentNoClass);

      expect(result, isA<Failure<PvpBattleSetup>>());
    });

    test('returns Failure when createAvatarFromUser throws', () async {
      when(
        () => mockBattleSetupService.createAvatarFromUser(
          user: any(named: 'user'),
          level: any(named: 'level'),
          realLifeStats: any(named: 'realLifeStats'),
        ),
      ).thenThrow(Exception('Equipment loading failed'));

      final result = await useCase.call(testOpponent);

      expect(result, isA<Failure<PvpBattleSetup>>());
    });
  });
}
