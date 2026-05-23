import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scope/app/sync/cleanup_ephemeral_entities_usecase.dart';
import 'package:scope/features/adventure_board/data/repository/adventure_quest_monster_repository_impl.dart';
import 'package:scope/features/adventure_board/data/repository/adventure_quest_repository_impl.dart';
import 'package:scope/features/arena/data/repository/arena_fight_repository_impl.dart';
import 'package:scope/features/shop/data/repository/daily_shop_item_repository_impl.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_dao.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_monster_dao.dart';
import 'package:scope_core/layers/data/local/daos/arena/arena_fight_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/daily_shop_items_dao.dart';
import 'package:scope_core/layers/data/local/tables/adventure_board/adventure_quest_tier.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/monsters/monster_class_type.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// Real-DB integration test for the cleanup use-case. SQLite enforces the
// adventure_quest_monsters to adventure_quests FK without CASCADE, so the
// quest hard-delete would fail if any monster still references it. The
// use-case deletes monsters first. This test pins that ordering.
void main() {
  late AppDatabase database;
  late CleanupEphemeralEntitiesUseCase useCase;

  const userId = 'cleanup-test-user';
  const premadeMonsterId = 'cleanup-test-premade-monster';

  // Anything older than now minus 8 days is stale.
  final fakeNow = DateTime(2026, 4, 11, 12);
  final stale = DateTime(2026, 3);
  final fresh = DateTime(2026, 4, 10, 12);

  setUp(() async {
    LoggerService.isTestMode = true;
    MockableDate.setTestNow(fakeNow);
    database = AppDatabase.forTesting();

    // FK targets: user row and a premade monster.
    await database
        .into(database.usersTable)
        .insert(
          UsersTableCompanion.insert(
            id: userId,
            userName: 'cleanup',
            isAnonymous: false,
            email: 'cleanup@test.com',
            createdAt: Value(fakeNow),
            updatedAtUtc: fakeNow.toUtc(),
          ),
        );
    await database
        .into(database.premadeMonstersTable)
        .insert(
          PremadeMonstersTableCompanion.insert(
            id: premadeMonsterId,
            name: 'Goblin',
            description: '',
            monsterClass: MonsterClassType.brawler,
            armorWeight: 1,
            strengthWeight: 1,
            intelligenceWeight: 1,
            speedWeight: 1,
            luckWeight: 1,
            vitalityWeight: 1,
            imagePath: '/m.png',
            createdAt: Value(fakeNow),
            updatedAtUtc: fakeNow.toUtc(),
          ),
        );

    useCase = CleanupEphemeralEntitiesUseCase(
      DailyShopItemRepositoryImpl(DailyShopItemsDao(database)),
      AdventureQuestMonsterRepositoryImpl(AdventureQuestMonsterDao(database)),
      AdventureQuestRepositoryImpl(AdventureQuestDao(database)),
      ArenaFightRepositoryImpl(ArenaFightDao(database)),
    );
  });

  tearDown(() async {
    MockableDate.resetTestNow();
    await database.close();
  });

  Future<void> insertQuest(String id, DateTime createdAt) async {
    await database
        .into(database.adventureQuestsTable)
        .insert(
          AdventureQuestsTableCompanion.insert(
            id: id,
            name: 'q-$id',
            description: '',
            templateId: 'tpl',
            journeyImagePath: '/j.png',
            tier: AdventureQuestTier.bossFightOnly,
            timerMinutes: 30,
            revealAt: DateTime.utc(2026),
            userId: userId,
            createdAt: Value(createdAt),
            updatedAtUtc: createdAt.toUtc(),
          ),
        );
  }

  Future<void> insertMonster({
    required String id,
    required String questId,
    required DateTime createdAt,
    required int position,
    bool isDeleted = false,
  }) async {
    await database
        .into(database.adventureQuestMonstersTable)
        .insert(
          AdventureQuestMonstersTableCompanion.insert(
            id: id,
            adventureQuestId: questId,
            premadeMonsterId: premadeMonsterId,
            userId: userId,
            level: 1,
            position: position,
            isDeleted: Value(isDeleted),
            createdAt: Value(createdAt),
            updatedAtUtc: createdAt.toUtc(),
          ),
        );
  }

  Future<void> insertShopItem(String id, DateTime createdAt) async {
    await database
        .into(database.dailyShopItemsTable)
        .insert(
          DailyShopItemsTableCompanion.insert(
            id: id,
            userId: userId,
            name: 's-$id',
            description: '',
            imagePath: '/s.png',
            itemType: ItemType.weapon,
            baseStats: '{}',
            bonusStats: '{}',
            itemLevel: 1,
            rarity: ItemRarity.common,
            templateId: 'tpl',
            createdAt: Value(createdAt),
            updatedAtUtc: createdAt.toUtc(),
          ),
        );
  }

  Future<void> insertArenaFight(String id, DateTime createdAt) async {
    await database
        .into(database.arenaFightsTable)
        .insert(
          ArenaFightsTableCompanion.insert(
            id: id,
            userId: userId,
            opponentId: 'opp',
            createdAt: Value(createdAt),
            updatedAtUtc: createdAt.toUtc(),
          ),
        );
  }

  test(
    'hard-deletes a stale quest WITH a soft-deleted monster tombstone '
    'without FK violation',
    () async {
      // Arrange: stale quest with one live monster and one tombstone.
      // Both rows must get hard-deleted.
      await insertQuest('stale-quest', stale);
      await insertMonster(
        id: 'm-live',
        questId: 'stale-quest',
        createdAt: stale,
        position: 0,
      );
      await insertMonster(
        id: 'm-tomb',
        questId: 'stale-quest',
        createdAt: stale,
        position: 1,
        isDeleted: true,
      );

      // Act
      final result = await useCase(NoParams());

      // Assert
      expect(result, isA<Success<void>>());
      final remainingQuests = await database
          .select(database.adventureQuestsTable)
          .get();
      final remainingMonsters = await database
          .select(database.adventureQuestMonstersTable)
          .get();
      expect(remainingQuests, isEmpty);
      expect(remainingMonsters, isEmpty);
    },
  );

  test('keeps fresh rows and only removes stale rows', () async {
    await insertQuest('stale-quest', stale);
    await insertMonster(
      id: 'm-stale',
      questId: 'stale-quest',
      createdAt: stale,
      position: 0,
    );
    await insertQuest('fresh-quest', fresh);
    await insertMonster(
      id: 'm-fresh',
      questId: 'fresh-quest',
      createdAt: fresh,
      position: 0,
    );

    final result = await useCase(NoParams());

    expect(result, isA<Success<void>>());
    final remainingQuests = await database
        .select(database.adventureQuestsTable)
        .get();
    final remainingMonsters = await database
        .select(database.adventureQuestMonstersTable)
        .get();
    expect(remainingQuests.map((q) => q.id), ['fresh-quest']);
    expect(remainingMonsters.map((m) => m.id), ['m-fresh']);
  });

  test('cleans up stale shop items and arena fights', () async {
    await insertShopItem('s-stale', stale);
    await insertShopItem('s-fresh', fresh);
    await insertArenaFight('f-stale', stale);
    await insertArenaFight('f-fresh', fresh);

    final result = await useCase(NoParams());

    expect(result, isA<Success<void>>());
    final shopItems = await database.select(database.dailyShopItemsTable).get();
    final fights = await database.select(database.arenaFightsTable).get();
    expect(shopItems.map((s) => s.id), ['s-fresh']);
    expect(fights.map((f) => f.id), ['f-fresh']);
  });

  test('is a no-op when there is nothing to clean', () async {
    final result = await useCase(NoParams());
    expect(result, isA<Success<void>>());
  });
}
