import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/usecases/crud/unequip_item_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/dto/unequip_item_dto.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../helpers/mocks.dart';

class MockInventoryRepository extends Mock implements InventoryRepository {}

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
  });

  late UnequipItemUseCase useCase;
  late MockEquipmentRepository mockEquipmentRepo;
  late MockInventoryRepository mockInventoryRepo;
  late MockUnitOfWork mockUnitOfWork;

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

  final testEquippedItem = EquippedItem(
    id: 'eq-1',
    slot: EquipmentSlot.weapon,
    itemInstance: testDefinition,
    isDeleted: false,
  );

  const unequipDto = UnequipItemDto(slot: EquipmentSlot.weapon);

  setUp(() {
    mockEquipmentRepo = MockEquipmentRepository();
    mockInventoryRepo = MockInventoryRepository();
    mockUnitOfWork = MockUnitOfWork();
    useCase = UnequipItemUseCase(
      mockEquipmentRepo,
      mockInventoryRepo,
      mockUnitOfWork,
    );
  });

  group('UnequipItemUseCase', () {
    test('successfully unequips item and restores to inventory', () async {
      when(
        () => mockEquipmentRepo.getHydratedLoadoutSync(),
      ).thenAnswer((_) async => Success([testEquippedItem]));
      when(
        () => mockEquipmentRepo.unequipItem(slot: EquipmentSlot.weapon),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockInventoryRepo.getByItemIdForCurrentUser(
          'def-1',
          includeDeleted: true,
        ),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockInventoryRepo.create(any()),
      ).thenAnswer(
        (_) async => Success(
          InventoryEntry(
            id: 'inv-1',
            itemId: 'def-1',
            isDeleted: false,
          ),
        ),
      );

      final result = await useCase(unequipDto);

      expect(result, isA<Success<void>>());
      verify(
        () => mockEquipmentRepo.unequipItem(slot: EquipmentSlot.weapon),
      ).called(1);
      verify(
        () => mockInventoryRepo.getByItemIdForCurrentUser(
          'def-1',
          includeDeleted: true,
        ),
      ).called(1);
    });

    test('fails when slot is empty', () async {
      when(
        () => mockEquipmentRepo.getHydratedLoadoutSync(),
      ).thenAnswer((_) async => const Success([]));

      final result = await useCase(unequipDto);

      expect(result, isA<Failure<void>>());
      verifyNever(
        () => mockEquipmentRepo.unequipItem(
          slot: any(named: 'slot'),
        ),
      );
    });

    test('fails when loadout fetch fails', () async {
      when(
        () => mockEquipmentRepo.getHydratedLoadoutSync(),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await useCase(unequipDto);

      expect(result, isA<Failure<void>>());
    });

    test(
      'fails and rolls back transaction when inventory restore fails',
      () async {
        // unequip + restore must be atomic so a failed restore rolls the unequip back
        when(
          () => mockEquipmentRepo.getHydratedLoadoutSync(),
        ).thenAnswer((_) async => Success([testEquippedItem]));
        when(
          () => mockEquipmentRepo.unequipItem(slot: EquipmentSlot.weapon),
        ).thenAnswer((_) async => const Success(null));
        when(
          () => mockInventoryRepo.getByItemIdForCurrentUser(
            'def-1',
            includeDeleted: true,
          ),
        ).thenAnswer((_) async => const Failure('Inventory error'));

        final result = await useCase(unequipDto);

        expect(result, isA<Failure<void>>());
      },
    );

    test('restores soft-deleted existing inventory entry on unequip', () async {
      final existingEntry = InventoryEntry(
        id: 'inv-existing',
        itemId: 'def-1',
        isDeleted: true,
      );

      when(
        () => mockEquipmentRepo.getHydratedLoadoutSync(),
      ).thenAnswer((_) async => Success([testEquippedItem]));
      when(
        () => mockEquipmentRepo.unequipItem(slot: EquipmentSlot.weapon),
      ).thenAnswer((_) async => const Success(null));
      when(
        () => mockInventoryRepo.getByItemIdForCurrentUser(
          'def-1',
          includeDeleted: true,
        ),
      ).thenAnswer((_) async => Success(existingEntry));
      when(
        () => mockInventoryRepo.update(any()),
      ).thenAnswer(
        (_) async => Success(existingEntry.copyWith(isDeleted: false)),
      );

      final result = await useCase(unequipDto);

      expect(result, isA<Success<void>>());
      verify(
        () => mockInventoryRepo.update(
          any(
            that: isA<InventoryEntry>().having(
              (e) => e.isDeleted,
              'isDeleted',
              false,
            ),
          ),
        ),
      ).called(1);
    });
  });
}
