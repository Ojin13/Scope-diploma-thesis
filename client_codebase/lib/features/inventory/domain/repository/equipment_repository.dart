import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipment_slot.dart';
import 'package:scope_core/scope_core.dart';

abstract class EquipmentRepository extends BaseRepository<EquippedItem> {
  Result<Stream<List<EquippedItem>>> getHydratedStream();

  Future<Result<List<EquippedItem>>> getHydratedLoadoutSync();

  Future<Result<EquippedItem>> equipItem({
    required EquipmentSlot slot,
    required String itemInstanceId,
  });

  Future<Result<void>> unequipItem({required EquipmentSlot slot});

  Future<Result<void>> deleteByItemInstanceId(String itemInstanceId);
}
