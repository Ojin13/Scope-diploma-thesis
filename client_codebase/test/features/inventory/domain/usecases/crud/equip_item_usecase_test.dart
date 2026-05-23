import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/usecases/crud/equip_item_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/dto/equip_item_dto.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/scope_core.dart';

import '../../../../../helpers/mocks.dart';

class MockInventoryRepository extends Mock implements InventoryRepository {}

class MockItemInstanceRepository extends Mock
    implements ItemInstanceRepository {}

void main() {
  setUpAll(() {
    registerFallbackValue(
      InventoryEntry(
        id: '',
        itemId: '',
        isDeleted: false,
      ),
    );
    registerFallbackValue(EquipmentSlot.weapon);
    registerFallbackValue(
      const AnalyticsEvent.itemEquipped(
        slot: EquipmentSlot.weapon,
        rarity: ItemRarity.common,
      ),
    );
    registerFallbackValue(ChecklistItemType.equipFirstItem);
  });

  late EquipItemUseCase useCase;
  late MockEquipmentRepository mockEquipmentRepo;
  late MockInventoryRepository mockInventoryRepo;
  late MockItemInstanceRepository mockItemDefRepo;
  late MockUnitOfWork mockUnitOfWork;
  late MockAnalyticsService mockAnalyticsService;
  late MockCompleteChecklistItemUseCase mockCompleteChecklistItemUseCase;

  final testDefinition = ItemInstance(
    id: 'def-1',
    name: 'Iron Sword',
    description: 'A sturdy sword',
    imagePath: 'assets/items/sword.png',
    itemType: ItemType.weapon,
    baseStats: const {},
    bonusStats: const {},
    itemLevel: 1,
    rarity: ItemRarity.common,
    buyPrice: 100,
    isDeleted: false,
  );

  final testInventoryEntry = InventoryEntry(
    id: 'inv-1',
    itemId: 'def-1',
    isDeleted: false,
  );

  final testEquippedItem = EquippedItem(
    id: 'eq-1',
    slot: EquipmentSlot.weapon,
    itemInstance: testDefinition,
    isDeleted: false,
  );

  const equipDto = EquipItemDto(
    slot: EquipmentSlot.weapon,
    itemInstanceId: 'def-1',
  );

  setUp(() {
    mockEquipmentRepo = MockEquipmentRepository();
    mockInventoryRepo = MockInventoryRepository();
    mockItemDefRepo = MockItemInstanceRepository();
    mockUnitOfWork = MockUnitOfWork();
    mockAnalyticsService = MockAnalyticsService();
    mockCompleteChecklistItemUseCase = MockCompleteChecklistItemUseCase();
    when(
      () => mockAnalyticsService.logEvent(any()),
    ).thenAnswer((_) async {});
    when(
      () => mockCompleteChecklistItemUseCase(any()),
    ).thenAnswer((_) async => const Success(null));
    useCase = EquipItemUseCase(
      mockEquipmentRepo,
      mockInventoryRepo,
      mockItemDefRepo,
      mockUnitOfWork,
      mockAnalyticsService,
      mockCompleteChecklistItemUseCase,
    );
  });

  group('EquipItemUseCase', () {
    test('successfully equips item into empty slot', () async {
      // Arrange
      when(
        () => mockItemDefRepo.getById('def-1'),
      ).thenAnswer((_) async => Success(testDefinition));
      when(
        () => mockInventoryRepo.getByItemIdForCurrentUser('def-1'),
      ).thenAnswer((_) async => Success(testInventoryEntry));
      when(
        () => mockEquipmentRepo.getHydratedLoadoutSync(),
      ).thenAnswer((_) async => const Success([]));
      when(
        () => mockInventoryRepo.delete('inv-1'),
      ).thenAnswer((_) async => const Success(1));
      when(
        () => mockEquipmentRepo.equipItem(
          slot: EquipmentSlot.weapon,
          itemInstanceId: 'def-1',
        ),
      ).thenAnswer((_) async => Success(testEquippedItem));

      // Act
      final result = await useCase(equipDto);

      // Assert
      expect(result, isA<Success<EquippedItem>>());
      verify(
        () => mockEquipmentRepo.equipItem(
          slot: EquipmentSlot.weapon,
          itemInstanceId: 'def-1',
        ),
      ).called(1);
    });

    test('fails when item definition not found', () async {
      // Arrange
      when(
        () => mockItemDefRepo.getById('def-1'),
      ).thenAnswer((_) async => const Failure('Not found'));

      // Act
      final result = await useCase(equipDto);

      // Assert
      expect(result, isA<Failure<EquippedItem>>());
      verifyNever(
        () => mockEquipmentRepo.equipItem(
          slot: any(named: 'slot'),
          itemInstanceId: any(named: 'itemInstanceId'),
        ),
      );
    });

    test('fails when item type does not match target slot', () async {
      // Arrange
      final helmetDef = ItemInstance(
        id: 'def-helmet',
        name: 'Iron Helmet',
        description: 'Helmet',
        imagePath: 'assets/items/helmet.png',
        itemType: ItemType.helmet,
        baseStats: const {},
        bonusStats: const {},
        itemLevel: 1,
        rarity: ItemRarity.common,
        buyPrice: 100,
        isDeleted: false,
      );

      when(
        () => mockItemDefRepo.getById('def-1'),
      ).thenAnswer((_) async => Success(helmetDef));

      // Act
      final result = await useCase(equipDto);

      // Assert
      expect(result, isA<Failure<EquippedItem>>());
      verifyNever(
        () => mockInventoryRepo.getByItemIdForCurrentUser(any()),
      );
    });

    test('fails when item not in inventory', () async {
      // Arrange
      when(
        () => mockItemDefRepo.getById('def-1'),
      ).thenAnswer((_) async => Success(testDefinition));
      when(
        () => mockInventoryRepo.getByItemIdForCurrentUser('def-1'),
      ).thenAnswer((_) async => const Success(null));

      // Act
      final result = await useCase(equipDto);

      // Assert
      expect(result, isA<Failure<EquippedItem>>());
    });

    test('fails when inventory entry is deleted', () async {
      // Arrange
      when(
        () => mockItemDefRepo.getById('def-1'),
      ).thenAnswer((_) async => Success(testDefinition));
      when(
        () => mockInventoryRepo.getByItemIdForCurrentUser('def-1'),
      ).thenAnswer(
        (_) async => Success(testInventoryEntry.copyWith(isDeleted: true)),
      );

      // Act
      final result = await useCase(equipDto);

      // Assert
      expect(result, isA<Failure<EquippedItem>>());
    });

    test('swaps current item when slot is occupied', () async {
      // Arrange
      final oldEquippedItem = EquippedItem(
        id: 'eq-old',
        slot: EquipmentSlot.weapon,
        itemInstance: ItemInstance(
          id: 'def-old',
          name: 'Old Sword',
          description: 'Rusty',
          imagePath: 'assets/items/old.png',
          itemType: ItemType.weapon,
          baseStats: const {},
          bonusStats: const {},
          itemLevel: 1,
          rarity: ItemRarity.common,
          buyPrice: 100,
          isDeleted: false,
        ),
        isDeleted: false,
      );

      when(
        () => mockItemDefRepo.getById('def-1'),
      ).thenAnswer((_) async => Success(testDefinition));

      when(
        () => mockInventoryRepo.getByItemIdForCurrentUser('def-1'),
      ).thenAnswer((_) async => Success(testInventoryEntry));

      when(
        () => mockEquipmentRepo.getHydratedLoadoutSync(),
      ).thenAnswer((_) async => Success([oldEquippedItem]));

      when(
        () => mockInventoryRepo.getByItemIdForCurrentUser(
          'def-old',
          includeDeleted: true,
        ),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockInventoryRepo.create(any()),
      ).thenAnswer(
        (_) async => Success(
          InventoryEntry(
            id: 'inv-new',
            itemId: 'def-old',
            isDeleted: false,
          ),
        ),
      );

      when(
        () => mockInventoryRepo.getByItemIdForCurrentUser('def-1'),
      ).thenAnswer((_) async => Success(testInventoryEntry));
      when(
        () => mockInventoryRepo.delete('inv-1'),
      ).thenAnswer((_) async => const Success(1));

      when(
        () => mockEquipmentRepo.equipItem(
          slot: EquipmentSlot.weapon,
          itemInstanceId: 'def-1',
        ),
      ).thenAnswer((_) async => Success(testEquippedItem));

      // Act
      final result = await useCase(equipDto);

      // Assert
      expect(result, isA<Success<EquippedItem>>());
      verify(
        () => mockInventoryRepo.getByItemIdForCurrentUser(
          'def-old',
          includeDeleted: true,
        ),
      ).called(1);
    });
  });
}
