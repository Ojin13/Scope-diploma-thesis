part of 'user_equipment_bloc.dart';

@freezed
sealed class UserEquipmentBlocEvent with _$UserEquipmentBlocEvent {
  const factory UserEquipmentBlocEvent.loadUserEquipment(String userId) =
      _LoadUserEquipment;
}
