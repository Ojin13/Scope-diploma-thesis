import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/services/item_generation_service.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope/features/shop/domain/services/daily_shop_service.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../helpers/test_helpers.dart';

class MockItemGenerationService extends Mock implements ItemGenerationService {}

void main() {
  late DailyShopService service;
  late MockDailyShopItemRepository dailyShopItemRepository;
  late MockItemGenerationService itemGenerationService;
  late MockUserRepository userRepository;

  final testDate = DateTime(2026, 2, 28);

  DailyShopItem createShopItem({
    required String id,
    required String name,
    required String templateId,
    bool isDeleted = false,
    DateTime? createdAt,
  }) {
    return DailyShopItem(
      id: id,
      name: name,
      description: 'A test item.',
      imagePath: 'assets/items/$id.png',
      itemType: ItemType.weapon,
      itemLevel: 1,
      rarity: ItemRarity.common,
      baseStats: const {GameStatKey.attackPower: 5},
      bonusStats: const {},
      buyPrice: 50,
      templateId: templateId,
      isDeleted: isDeleted,
      createdAt: createdAt ?? testDate,
    );
  }

  ItemInstance createItemInstance({
    required String name,
    required ItemType itemType,
  }) {
    return ItemInstance(
      id: 'generated-item-id',
      name: name,
      description: 'Generated item.',
      imagePath: 'assets/items/generated.png',
      itemType: itemType,
      itemLevel: 5,
      rarity: ItemRarity.common,
      baseStats: const {GameStatKey.attackPower: 10},
      bonusStats: const {},
      buyPrice: 100,
      isDeleted: false,
    );
  }

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      const ItemTemplate(
        templateId: 'fallback-tpl',
        name: 'Fallback',
        description: 'Fallback item.',
        itemType: ItemType.weapon,
        statWeights: {'attackPower': 1.0},
        imagePath: 'assets/items/fallback.png',
      ),
    );
    registerFallbackValue(ItemRarity.common);
  });

  setUp(() {
    MockableDate.setTestNow(testDate);
    dailyShopItemRepository = MockDailyShopItemRepository();
    itemGenerationService = MockItemGenerationService();
    userRepository = MockUserRepository();
    service = DailyShopService(
      dailyShopItemRepository,
      itemGenerationService,
      userRepository,
    );
  });

  tearDown(MockableDate.resetTestNow);

  group('DailyShopService', () {
    group('ensureTodaysShopExists', () {
      test("skips generation when today's items already exist", () async {
        final todaysItems = [
          createShopItem(
            id: 'shop-1',
            name: 'Sword',
            templateId: 'tpl-1',
            createdAt: testDate,
          ),
        ];

        when(
          () => dailyShopItemRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(todaysItems));

        final result = await service.ensureTodaysShopExists();

        expect(result, isA<Success<void>>());
        verifyNever(() => dailyShopItemRepository.create(any()));
        verifyNever(() => dailyShopItemRepository.delete(any()));
      });

      test(
        'soft-deletes old items and generates new ones on a new day',
        () async {
          final yesterdaysItems = [
            createShopItem(
              id: 'old-1',
              name: 'Old Sword',
              templateId: 'tpl-1',
              createdAt: testDate.subtract(const Duration(days: 1)),
            ),
          ];

          final testUser = AppUserBuilder().withExpAmount(0).build();

          when(
            () => dailyShopItemRepository.getSnapshot(),
          ).thenAnswer((_) async => Success(yesterdaysItems));
          when(
            () => dailyShopItemRepository.delete(any()),
          ).thenAnswer((_) async => const Success(1));
          when(
            () => userRepository.getCurrentUser(),
          ).thenAnswer((_) async => Success(testUser));
          when(
            () => itemGenerationService.generate(
              template: any(named: 'template'),
              level: any(named: 'level'),
              rarity: any(named: 'rarity'),
            ),
          ).thenReturn(
            createItemInstance(name: 'Generated', itemType: ItemType.weapon),
          );
          when(
            () => dailyShopItemRepository.create(any()),
          ).thenAnswer(
            (invocation) async =>
                Success(invocation.positionalArguments[0] as DailyShopItem),
          );

          final result = await service.ensureTodaysShopExists();

          expect(result, isA<Success<void>>());
          verify(() => dailyShopItemRepository.delete('old-1')).called(1);
          verify(
            () => dailyShopItemRepository.create(any()),
          ).called(dailyShopItemCount);
        },
      );

      test('generates items when no items exist', () async {
        final testUser = AppUserBuilder().withExpAmount(0).build();

        when(
          () => dailyShopItemRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));
        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(testUser));
        when(
          () => itemGenerationService.generate(
            template: any(named: 'template'),
            level: any(named: 'level'),
            rarity: any(named: 'rarity'),
          ),
        ).thenReturn(
          createItemInstance(name: 'Generated', itemType: ItemType.weapon),
        );
        when(
          () => dailyShopItemRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as DailyShopItem),
        );

        final result = await service.ensureTodaysShopExists();

        expect(result, isA<Success<void>>());
        verify(
          () => dailyShopItemRepository.create(any()),
        ).called(dailyShopItemCount);
      });

      test('defaults to level 1 when user fetch fails', () async {
        when(
          () => dailyShopItemRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));
        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer((_) async => const Failure('no user'));
        when(
          () => itemGenerationService.generate(
            template: any(named: 'template'),
            level: any(named: 'level'),
            rarity: any(named: 'rarity'),
          ),
        ).thenReturn(
          createItemInstance(name: 'Generated', itemType: ItemType.weapon),
        );
        when(
          () => dailyShopItemRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as DailyShopItem),
        );

        final result = await service.ensureTodaysShopExists();

        expect(result, isA<Success<void>>());
        verify(
          () => itemGenerationService.generate(
            template: any(named: 'template'),
            level: 1,
            rarity: any(named: 'rarity'),
          ),
        ).called(dailyShopItemCount);
      });

      test('returns Failure when snapshot fetch fails', () async {
        when(
          () => dailyShopItemRepository.getSnapshot(),
        ).thenAnswer((_) async => const Failure('DB error'));

        final result = await service.ensureTodaysShopExists();

        expect(result, isA<Failure<void>>());
      });

      test(
        "ignores deleted items when checking if today's items exist",
        () async {
          final deletedTodaysItems = [
            createShopItem(
              id: 'shop-1',
              name: 'Deleted Sword',
              templateId: 'tpl-1',
              createdAt: testDate,
              isDeleted: true,
            ),
          ];

          final testUser = AppUserBuilder().withExpAmount(0).build();

          when(
            () => dailyShopItemRepository.getSnapshot(),
          ).thenAnswer((_) async => Success(deletedTodaysItems));
          when(
            () => userRepository.getCurrentUser(),
          ).thenAnswer((_) async => Success(testUser));
          when(
            () => itemGenerationService.generate(
              template: any(named: 'template'),
              level: any(named: 'level'),
              rarity: any(named: 'rarity'),
            ),
          ).thenReturn(
            createItemInstance(name: 'Generated', itemType: ItemType.weapon),
          );
          when(
            () => dailyShopItemRepository.create(any()),
          ).thenAnswer(
            (invocation) async =>
                Success(invocation.positionalArguments[0] as DailyShopItem),
          );

          final result = await service.ensureTodaysShopExists();

          expect(result, isA<Success<void>>());
          verify(
            () => dailyShopItemRepository.create(any()),
          ).called(dailyShopItemCount);
        },
      );

      test('generates items with unique templates', () async {
        final testUser = AppUserBuilder().withExpAmount(0).build();
        final capturedTemplates = <ItemTemplate>[];

        when(
          () => dailyShopItemRepository.getSnapshot(),
        ).thenAnswer((_) async => const Success([]));
        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(testUser));
        when(
          () => itemGenerationService.generate(
            template: any(named: 'template'),
            level: any(named: 'level'),
            rarity: any(named: 'rarity'),
          ),
        ).thenAnswer((invocation) {
          final template = invocation.namedArguments[#template] as ItemTemplate;
          capturedTemplates.add(template);
          return createItemInstance(
            name: template.name,
            itemType: template.itemType,
          );
        });
        when(
          () => dailyShopItemRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as DailyShopItem),
        );

        await service.ensureTodaysShopExists();

        final templateIds = capturedTemplates.map((t) => t.templateId).toSet();
        expect(templateIds, hasLength(dailyShopItemCount));
      });

      test(
        'generates items with valid rarities including epic and legendary',
        () async {
          final testUser = AppUserBuilder().withExpAmount(0).build();
          final capturedRarities = <ItemRarity>[];

          when(
            () => dailyShopItemRepository.getSnapshot(),
          ).thenAnswer((_) async => const Success([]));
          when(
            () => userRepository.getCurrentUser(),
          ).thenAnswer((_) async => Success(testUser));
          when(
            () => itemGenerationService.generate(
              template: any(named: 'template'),
              level: any(named: 'level'),
              rarity: any(named: 'rarity'),
            ),
          ).thenAnswer((invocation) {
            final rarity = invocation.namedArguments[#rarity] as ItemRarity;
            capturedRarities.add(rarity);
            return createItemInstance(
              name: 'Item',
              itemType: ItemType.weapon,
            );
          });
          when(
            () => dailyShopItemRepository.create(any()),
          ).thenAnswer(
            (invocation) async =>
                Success(invocation.positionalArguments[0] as DailyShopItem),
          );

          await service.ensureTodaysShopExists();

          for (final rarity in capturedRarities) {
            expect(
              rarity,
              anyOf(
                ItemRarity.common,
                ItemRarity.rare,
                ItemRarity.epic,
                ItemRarity.legendary,
              ),
              reason: 'Shop items should be a valid rarity',
            );
          }
        },
      );
    });

    group('regenerateShopItems', () {
      test('soft-deletes existing items and generates new ones', () async {
        final existingItems = [
          createShopItem(
            id: 'shop-1',
            name: 'Sword',
            templateId: 'tpl-1',
            createdAt: testDate,
          ),
          createShopItem(
            id: 'shop-2',
            name: 'Shield',
            templateId: 'tpl-2',
            createdAt: testDate,
          ),
        ];

        final testUser = AppUserBuilder().withExpAmount(0).build();

        when(
          () => dailyShopItemRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(existingItems));
        when(
          () => dailyShopItemRepository.delete(any()),
        ).thenAnswer((_) async => const Success(1));
        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(testUser));
        when(
          () => itemGenerationService.generate(
            template: any(named: 'template'),
            level: any(named: 'level'),
            rarity: any(named: 'rarity'),
          ),
        ).thenReturn(
          createItemInstance(name: 'Generated', itemType: ItemType.weapon),
        );
        when(
          () => dailyShopItemRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as DailyShopItem),
        );

        final result = await service.regenerateShopItems();

        expect(result, isA<Success<void>>());
        verify(() => dailyShopItemRepository.delete('shop-1')).called(1);
        verify(() => dailyShopItemRepository.delete('shop-2')).called(1);
        verify(
          () => dailyShopItemRepository.create(any()),
        ).called(dailyShopItemCount);
      });

      test('skips already-deleted items when soft-deleting', () async {
        final mixedItems = [
          createShopItem(
            id: 'active-1',
            name: 'Active Item',
            templateId: 'tpl-1',
          ),
          createShopItem(
            id: 'deleted-1',
            name: 'Deleted Item',
            templateId: 'tpl-2',
            isDeleted: true,
          ),
        ];

        final testUser = AppUserBuilder().withExpAmount(0).build();

        when(
          () => dailyShopItemRepository.getSnapshot(),
        ).thenAnswer((_) async => Success(mixedItems));
        when(
          () => dailyShopItemRepository.delete(any()),
        ).thenAnswer((_) async => const Success(1));
        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(testUser));
        when(
          () => itemGenerationService.generate(
            template: any(named: 'template'),
            level: any(named: 'level'),
            rarity: any(named: 'rarity'),
          ),
        ).thenReturn(
          createItemInstance(name: 'Generated', itemType: ItemType.weapon),
        );
        when(
          () => dailyShopItemRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as DailyShopItem),
        );

        final result = await service.regenerateShopItems();

        expect(result, isA<Success<void>>());
        verify(() => dailyShopItemRepository.delete('active-1')).called(1);
        verifyNever(() => dailyShopItemRepository.delete('deleted-1'));
      });

      test('returns Failure when snapshot fetch fails', () async {
        when(
          () => dailyShopItemRepository.getSnapshot(),
        ).thenAnswer((_) async => const Failure('DB error'));

        final result = await service.regenerateShopItems();

        expect(result, isA<Failure<void>>());
      });
    });

    group('onItemPurchased', () {
      test('soft-deletes the shop item', () async {
        when(
          () => dailyShopItemRepository.delete('shop-1'),
        ).thenAnswer((_) async => const Success(1));

        final result = await service.onItemPurchased('shop-1');

        expect(result, isA<Success<int>>());
        verify(() => dailyShopItemRepository.delete('shop-1')).called(1);
      });
    });

    group('shopItemsStream', () {
      test('delegates to repository getStream', () {
        when(
          () => dailyShopItemRepository.getStream(),
        ).thenReturn(Success(Stream.value([])));

        final result = service.shopItemsStream;

        expect(result, isA<Success<Stream<List<DailyShopItem>>>>());
        verify(() => dailyShopItemRepository.getStream()).called(1);
      });
    });
  });
}
