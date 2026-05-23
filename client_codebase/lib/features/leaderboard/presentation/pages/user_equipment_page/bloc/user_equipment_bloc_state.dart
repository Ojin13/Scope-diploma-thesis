part of 'user_equipment_bloc.dart';

enum UserEquipmentBlocStatus { initial, loading, loaded, error }

@freezed
abstract class UserEquipmentBlocState with _$UserEquipmentBlocState {
  const factory UserEquipmentBlocState({
    @Default(UserEquipmentBlocStatus.initial)
    UserEquipmentBlocStatus blocStatus,
    UserEquipmentProfile? profile,
  }) = _UserEquipmentBlocState;
}
