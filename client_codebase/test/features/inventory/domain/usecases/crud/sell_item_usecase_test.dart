import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope/features/inventory/domain/repository/inventory_repository.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope/features/inventory/domain/usecases/crud/sell_item_usecase.dart';
import 'package:scope/features/inventory/domain/usecases/dto/sell_item_dto.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/utils/result.dart';

import '../../../../../../test/helpers/builders/app_user_builder.dart';

class MockInventoryRepository extends Mock implements InventoryRepository {}

class MockEquipmentRepository extends Mock implements EquipmentRepository {}

class MockItemInstanceRepository extends Mock
    implements ItemInstanceRepository {}

class MockUserRepository extends Mock implements UserRepository {}

class MockUserEventQueuer extends Mock implements UserEventQueuer {}

void main() {
  late SellItemUseCase useCase;
  late MockInventoryRepository inventoryRepository;
  late MockEquipmentRepository equipmentRepository;
  late MockItemInstanceRepository itemInstanceRepository;
  late MockUserRepository userRepository;
  late MockUserEventQueuer mockUserEventQueuer;

  setUpAll(() {
    registerFallbackValue(
      InventoryEntry(
        id: 'fallback-id',
        itemId: 'fallback-item',
        isDeleted: false,
      ),
    );
    registerFallbackValue(RewardReason.sellItem);
  });

  setUp(() {
    inventoryRepository = MockInventoryRepository();
    equipmentRepository = MockEquipmentRepository();
    itemInstanceRepository = MockItemInstanceRepository();
    userRepository = MockUserRepository();
    mockUserEventQueuer = MockUserEventQueuer();

    when(
      () => mockUserEventQueuer.queueGrantRewardEvent(
        goldAmount: any(named: 'goldAmount'),
        expAmount: any(named: 'expAmount'),
        reason: any(named: 'reason'),
        idempotencyKey: any(named: 'idempotencyKey'),
      ),
    ).thenAnswer((_) async {});

    when(
      () => itemInstanceRepository.delete(any()),
    ).thenAnswer((_) async => const Success(1));

    when(
      () => equipmentRepository.deleteByItemInstanceId(any()),
    ).thenAnswer((_) async => const Success(null));

    useCase = SellItemUseCase(
      inventoryRepository,
      equipmentRepository,
      itemInstanceRepository,
      userRepository,
      mockUserEventQueuer,
    );
  });

  group('SellItemUseCase', () {
    test('returns Failure when inventory entry not found', () async {
      when(
        () => inventoryRepository.getByItemIdForCurrentUser('item-1'),
      ).thenAnswer((_) async => const Success(null));

      final result = await useCase(
        const SellItemDto(
          itemId: 'item-1',
          itemName: 'Sword',
          sellPrice: 10,
        ),
      );

      expect(result, isA<Failure<InventoryEntry>>());
    });

    test(
      'soft-deletes inventory entry and item instance, then grants gold',
      () async {
        final existing = InventoryEntry(
          id: 'inv-1',
          itemId: 'item-1',
          isDeleted: false,
        );
        final testUser = AppUserBuilder().withGoldAmount(100).build();

        when(
          () => inventoryRepository.getByItemIdForCurrentUser('item-1'),
        ).thenAnswer((_) async => Success(existing));
        when(
          () => inventoryRepository.delete('inv-1'),
        ).thenAnswer((_) async => const Success(1));
        when(
          () => userRepository.grantGold(10),
        ).thenAnswer(
          (_) async => Success(testUser.copyWith(goldAmount: 110)),
        );

        final result = await useCase(
          const SellItemDto(
            itemId: 'item-1',
            itemName: 'Sword',
            sellPrice: 10,
          ),
        );

        expect(result, isA<Success<InventoryEntry>>());
        verify(
          () => equipmentRepository.deleteByItemInstanceId('item-1'),
        ).called(1);
        verify(() => inventoryRepository.delete('inv-1')).called(1);
        verify(() => itemInstanceRepository.delete('item-1')).called(1);
        verify(() => userRepository.grantGold(10)).called(1);
      },
    );

    test('returns Failure when soft delete fails', () async {
      final existing = InventoryEntry(
        id: 'inv-1',
        itemId: 'item-1',
        isDeleted: false,
      );

      when(
        () => inventoryRepository.getByItemIdForCurrentUser('item-1'),
      ).thenAnswer((_) async => Success(existing));
      when(
        () => inventoryRepository.delete('inv-1'),
      ).thenAnswer((_) async => const Failure('DB error'));

      final result = await useCase(
        const SellItemDto(
          itemId: 'item-1',
          itemName: 'Sword',
          sellPrice: 10,
        ),
      );

      expect(result, isA<Failure<InventoryEntry>>());
      verifyNever(() => userRepository.grantGold(any()));
    });
  });
}
