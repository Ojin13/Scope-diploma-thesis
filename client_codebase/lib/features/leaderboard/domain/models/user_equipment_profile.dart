import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'user_equipment_profile.freezed.dart';

@freezed
abstract class UserEquipmentProfile with _$UserEquipmentProfile {
  const factory UserEquipmentProfile({
    required String id,
    required String userName,
    required int expAmount,
    AvatarClass? avatarClass,
    String? profilePictureFilename,
    @Default(0) int armor,
    @Default(0) int strength,
    @Default(0) int intelligence,
    @Default(0) int speed,
    @Default(0) int luck,
    @Default(0) int vitality,
    @Default(50) int realLifeStrength,
    @Default(50) int realLifeIntelligence,
    @Default(50) int realLifeSocial,
    @Default(50) int realLifeVitality,
    @Default(50) int realLifeClarity,
    @Default(50) int realLifeCharisma,
    @Default(50) int realLifeWillpower,
    @Default([]) List<EquippedItem> equippedItems,
  }) = _UserEquipmentProfile;
}
