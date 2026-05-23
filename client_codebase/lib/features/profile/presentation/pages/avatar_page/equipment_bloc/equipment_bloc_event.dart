part of 'equipment_bloc.dart';

@freezed
sealed class EquipmentBlocEvent with _$EquipmentBlocEvent {
  const factory EquipmentBlocEvent.watchEquipment() = _WatchEquipment;
  const factory EquipmentBlocEvent.equipItem({
    required EquipmentSlot slot,
    required String itemInstanceId,
  }) = _EquipItem;
  const factory EquipmentBlocEvent.unequipItem({
    required EquipmentSlot slot,
  }) = _UnequipItem;
}
