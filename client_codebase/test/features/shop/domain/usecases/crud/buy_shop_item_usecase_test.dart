import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/shop/domain/models/daily_shop_item.dart';
import 'package:scope/features/shop/domain/usecases/crud/buy_shop_item_usecase.dart';
import 'package:scope/features/shop/domain/usecases/dto/buy_shop_item_dto.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../../test/helpers/test_helpers.dart';

void main() {
  late BuyShopItemUseCase useCase;
  late MockDailyShopItemRepository dailyShopItemRepository;
  late MockItemInstanceRepository itemInstanceRepository;
  late MockInventoryRepository inventoryRepository;
  late MockUserRepository userRepository;
  late MockDailyShopService dailyShopService;
  late MockCompleteChecklistItemUseCase completeChecklistItemUseCase;
  late MockUserEventQueuer mockUserEventQueuer;

  final testShopItem = DailyShopItem(
    id: 'shop-1',
    name: 'Iron Sword',
    description: 'A sturdy blade.',
    imagePath: 'assets/items/iron_sword.png',
    itemType: ItemType.weapon,
    baseStats: const {GameStatKey.attackPower: 10},
    bonusStats: const {},
    buyPrice: 50,
    itemLevel: 1,
    rarity: ItemRarity.common,
    templateId: 'tpl-weapon-1',
    isDeleted: false,
  );

  const dto = BuyShopItemDto(
    shopItemId: 'shop-1',
    itemName: 'Iron Sword',
    buyPrice: 50,
  );

  setUpAll(() {
    initTestEnvironment();
    registerFallbackValue(
      InventoryEntry(
        id: 'fallback-id',
        itemId: 'fallback-item',
        isDeleted: false,
      ),
    );
    registerFallbackValue(
      ItemInstance(
        id: 'fallback-item-instance',
        name: 'Fallback',
        description: 'Fallback.',
        imagePath: 'fallback.png',
        itemType: ItemType.weapon,
        baseStats: const {},
        bonusStats: const {},
        buyPrice: 0,
        itemLevel: 1,
        rarity: ItemRarity.common,
        isDeleted: false,
      ),
    );
  });

  setUp(() {
    dailyShopItemRepository = MockDailyShopItemRepository();
    itemInstanceRepository = MockItemInstanceRepository();
    inventoryRepository = MockInventoryRepository();
    userRepository = MockUserRepository();
    dailyShopService = MockDailyShopService();
    completeChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    mockUserEventQueuer = MockUserEventQueuer();

    when(() => completeChecklistItemUseCase(any())).thenAnswer(
      (_) async => const Success(null),
    );

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async {});

    useCase = BuyShopItemUseCase(
      dailyShopItemRepository,
      itemInstanceRepository,
      inventoryRepository,
      userRepository,
      dailyShopService,
      completeChecklistItemUseCase,
      mockUserEventQueuer,
    );
  });

  group('BuyShopItemUseCase', () {
    test('returns Failure when shop item lookup fails', () async {
      when(
        () => dailyShopItemRepository.getById('shop-1'),
      ).thenAnswer((_) async => const Failure('item not found'));

      final result = await useCase(dto);

      expect(result, isA<Failure<InventoryEntry>>());
      verifyNever(() => userRepository.getCurrentUser());
    });

    test('returns Failure when shop item is already deleted', () async {
      when(
        () => dailyShopItemRepository.getById('shop-1'),
      ).thenAnswer(
        (_) async => Success(testShopItem.copyWith(isDeleted: true)),
      );

      final result = await useCase(dto);

      expect(result, isA<Failure<InventoryEntry>>());
      verifyNever(() => userRepository.getCurrentUser());
    });

    test('returns Failure when user has insufficient gold', () async {
      final poorUser = AppUserBuilder().withGoldAmount(30).build();

      when(
        () => dailyShopItemRepository.getById('shop-1'),
      ).thenAnswer((_) async => Success(testShopItem));
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(poorUser));

      final result = await useCase(dto);

      expect(result, isA<Failure<InventoryEntry>>());
      verifyNever(() => userRepository.grantGold(any()));
    });

    test(
      'deducts gold, creates item + entry, and soft-deletes on success',
      () async {
        final richUser = AppUserBuilder().withGoldAmount(200).build();

        when(
          () => dailyShopItemRepository.getById('shop-1'),
        ).thenAnswer((_) async => Success(testShopItem));
        when(
          () => userRepository.getCurrentUser(),
        ).thenAnswer((_) async => Success(richUser));
        when(
          () => userRepository.grantGold(-50),
        ).thenAnswer(
          (_) async => Success(richUser.copyWith(goldAmount: 150)),
        );
        when(
          () => itemInstanceRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as ItemInstance),
        );
        when(
          () => inventoryRepository.create(any()),
        ).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as InventoryEntry),
        );
        when(
          () => dailyShopService.onItemPurchased('shop-1'),
        ).thenAnswer((_) async => const Success(1));

        final result = await useCase(dto);

        expect(result, isA<Success<InventoryEntry>>());
        verify(() => userRepository.grantGold(-50)).called(1);
        verify(() => itemInstanceRepository.create(any())).called(1);
        verify(() => inventoryRepository.create(any())).called(1);
        verify(() => dailyShopService.onItemPurchased('shop-1')).called(1);
      },
    );

    test('refunds gold when item instance creation fails', () async {
      final richUser = AppUserBuilder().withGoldAmount(200).build();

      when(
        () => dailyShopItemRepository.getById('shop-1'),
      ).thenAnswer((_) async => Success(testShopItem));
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(richUser));
      when(
        () => userRepository.grantGold(-50),
      ).thenAnswer(
        (_) async => Success(richUser.copyWith(goldAmount: 150)),
      );
      when(
        () => itemInstanceRepository.create(any()),
      ).thenAnswer((_) async => const Failure('DB error'));
      when(
        () => userRepository.grantGold(50),
      ).thenAnswer((_) async => Success(richUser));

      final result = await useCase(dto);

      expect(result, isA<Failure<InventoryEntry>>());
      verify(() => userRepository.grantGold(-50)).called(1);
      verify(() => userRepository.grantGold(50)).called(1);
      verifyNever(() => dailyShopService.onItemPurchased(any()));
    });

    test('refunds gold when inventory entry creation fails', () async {
      final richUser = AppUserBuilder().withGoldAmount(200).build();

      when(
        () => dailyShopItemRepository.getById('shop-1'),
      ).thenAnswer((_) async => Success(testShopItem));
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => Success(richUser));
      when(
        () => userRepository.grantGold(-50),
      ).thenAnswer(
        (_) async => Success(richUser.copyWith(goldAmount: 150)),
      );
      when(
        () => itemInstanceRepository.create(any()),
      ).thenAnswer(
        (invocation) async =>
            Success(invocation.positionalArguments[0] as ItemInstance),
      );
      when(
        () => inventoryRepository.create(any()),
      ).thenAnswer((_) async => const Failure('DB error'));
      when(
        () => userRepository.grantGold(50),
      ).thenAnswer((_) async => Success(richUser));

      final result = await useCase(dto);

      expect(result, isA<Failure<InventoryEntry>>());
      verify(() => userRepository.grantGold(-50)).called(1);
      verify(() => userRepository.grantGold(50)).called(1);
      verifyNever(() => dailyShopService.onItemPurchased(any()));
    });

    test('returns Failure when no current user found', () async {
      when(
        () => dailyShopItemRepository.getById('shop-1'),
      ).thenAnswer((_) async => Success(testShopItem));
      when(
        () => userRepository.getCurrentUser(),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase(dto);

      expect(result, isA<Failure<InventoryEntry>>());
      verifyNever(() => userRepository.grantGold(any()));
    });
  });
}
