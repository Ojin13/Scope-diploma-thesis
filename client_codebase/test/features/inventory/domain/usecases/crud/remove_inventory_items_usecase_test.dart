import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/usecases/crud/remove_inventory_items_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/dto/remove_inventory_items_dto.dart';
import 'package:scope_core/utils/result.dart';

class MockInventoryRepository extends Mock implements InventoryRepository {}

class MockEquipmentRepository extends Mock implements EquipmentRepository {}

class MockItemInstanceRepository extends Mock
    implements ItemInstanceRepository {}

void main() {
  late RemoveInventoryItemsUseCase useCase;
  late MockInventoryRepository inventoryRepository;
  late MockEquipmentRepository equipmentRepository;
  late MockItemInstanceRepository itemInstanceRepository;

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
    equipmentRepository = MockEquipmentRepository();
    itemInstanceRepository = MockItemInstanceRepository();
    useCase = RemoveInventoryItemsUseCase(
      inventoryRepository,
      equipmentRepository,
      itemInstanceRepository,
    );

    when(
      () => equipmentRepository.deleteByItemInstanceId(any()),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => itemInstanceRepository.delete(any()),
    ).thenAnswer((_) async => const Success(1));
  });

  group('RemoveInventoryItemsUseCase', () {
    test('returns Failure when inventory row does not exist', () async {
      when(
        () => inventoryRepository.getByItemIdForCurrentUser('item-404'),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase(
        const RemoveInventoryItemsDto(itemId: 'item-404'),
      );

      expect(result, isA<Failure<InventoryEntry>>());
      verifyNever(() => inventoryRepository.delete(any()));
    });

    test(
      'deletes equipped item, inventory entry, and item instance',
      () async {
        final existing = InventoryEntry(
          id: 'inv-1',
          itemId: 'item-1',
          isDeleted: false,
        );

        when(
          () => inventoryRepository.getByItemIdForCurrentUser('item-1'),
        ).thenAnswer((_) async => Success(existing));
        when(() => inventoryRepository.delete('inv-1')).thenAnswer(
          (_) async => const Success(1),
        );

        final result = await useCase(
          const RemoveInventoryItemsDto(itemId: 'item-1'),
        );

        expect(result, isA<Success<InventoryEntry>>());
        verify(
          () => equipmentRepository.deleteByItemInstanceId('item-1'),
        ).called(1);
        verify(() => inventoryRepository.delete('inv-1')).called(1);
        verify(() => itemInstanceRepository.delete('item-1')).called(1);
      },
    );

    test('returns Failure when delete fails', () async {
      final existing = InventoryEntry(
        id: 'inv-3',
        itemId: 'item-1',
        isDeleted: false,
      );

      when(
        () => inventoryRepository.getByItemIdForCurrentUser('item-1'),
      ).thenAnswer((_) async => Success(existing));
      when(() => inventoryRepository.delete('inv-3')).thenAnswer(
        (_) async => const Failure('delete failed'),
      );

      final result = await useCase(
        const RemoveInventoryItemsDto(itemId: 'item-1'),
      );

      expect(result, isA<Failure<InventoryEntry>>());
    });
  });
}
