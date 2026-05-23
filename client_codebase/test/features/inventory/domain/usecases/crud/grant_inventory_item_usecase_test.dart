import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/usecases/crud/grant_inventory_item_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/dto/grant_inventory_item_dto.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/utils/result.dart';

class MockInventoryRepository extends Mock implements InventoryRepository {}

class MockItemInstanceRepository extends Mock
    implements ItemInstanceRepository {}

void main() {
  late GrantInventoryItemUseCase useCase;
  late MockInventoryRepository inventoryRepository;
  late MockItemInstanceRepository itemInstanceRepository;

  final itemInstance = ItemInstance(
    id: 'item-1',
    name: 'Training Sword',
    description: 'Starter weapon.',
    imagePath: 'assets/items/training_sword.png',
    itemType: ItemType.weapon,
    baseStats: const {GameStatKey.attackPower: 4},
    bonusStats: const {},
    itemLevel: 1,
    rarity: ItemRarity.common,
    buyPrice: 100,
    isDeleted: false,
  );

  setUpAll(() {
    registerFallbackValue(
      InventoryEntry(
        id: 'fallback-id',
        itemId: 'fallback-item',
        isDeleted: false,
      ),
    );
  });

  setUp(() {
    inventoryRepository = MockInventoryRepository();
    itemInstanceRepository = MockItemInstanceRepository();
    useCase = GrantInventoryItemUseCase(
      inventoryRepository,
      itemInstanceRepository,
    );
  });

  group('GrantInventoryItemUseCase', () {
    test('returns Failure when item definition is missing', () async {
      when(
        () => itemInstanceRepository.getById('item-404'),
      ).thenAnswer((_) async => const Failure('item_instance not found'));

      final result = await useCase(
        const GrantInventoryItemDto(itemId: 'item-404'),
      );

      expect(result, isA<Failure<InventoryEntry>>());
      verify(() => itemInstanceRepository.getById('item-404')).called(1);
      verifyNever(
        () => inventoryRepository.getByItemIdForCurrentUser(any()),
      );
      verifyNever(() => inventoryRepository.create(any()));
      verifyNever(() => inventoryRepository.update(any()));
    });

    test('creates a new inventory row when one does not exist', () async {
      when(
        () => itemInstanceRepository.getById('item-1'),
      ).thenAnswer((_) async => Success(itemInstance));
      when(
        () => inventoryRepository.getByItemIdForCurrentUser(
          'item-1',
          includeDeleted: true,
        ),
      ).thenAnswer((_) async => const Success(null));
      when(() => inventoryRepository.create(any())).thenAnswer(
        (invocation) async =>
            Success(invocation.positionalArguments[0] as InventoryEntry),
      );

      final result = await useCase(
        const GrantInventoryItemDto(itemId: 'item-1'),
      );

      expect(result, isA<Success<InventoryEntry>>());
      final created = switch (result) {
        Success(:final value) => value,
        Failure() => throw Exception('Expected success'),
      };
      expect(created.itemId, 'item-1');
      expect(created.isDeleted, isFalse);

      verify(
        () => inventoryRepository.getByItemIdForCurrentUser(
          'item-1',
          includeDeleted: true,
        ),
      ).called(1);
      verify(() => inventoryRepository.create(any())).called(1);
      verifyNever(() => inventoryRepository.update(any()));
    });

    test(
      'restores soft-deleted row when it exists',
      () async {
        final existing = InventoryEntry(
          id: 'inv-1',
          itemId: 'item-1',
          isDeleted: true,
        );

        when(
          () => itemInstanceRepository.getById('item-1'),
        ).thenAnswer((_) async => Success(itemInstance));
        when(
          () => inventoryRepository.getByItemIdForCurrentUser(
            'item-1',
            includeDeleted: true,
          ),
        ).thenAnswer((_) async => Success(existing));
        when(() => inventoryRepository.update(any())).thenAnswer(
          (invocation) async =>
              Success(invocation.positionalArguments[0] as InventoryEntry),
        );

        final result = await useCase(
          const GrantInventoryItemDto(itemId: 'item-1'),
        );

        expect(result, isA<Success<InventoryEntry>>());
        final updated = switch (result) {
          Success(:final value) => value,
          Failure() => throw Exception('Expected success'),
        };
        expect(updated.isDeleted, isFalse);
        verify(() => inventoryRepository.update(any())).called(1);
        verifyNever(() => inventoryRepository.create(any()));
      },
    );
  });
}
