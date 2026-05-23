import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/onboarding/onboarding_enums.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

// Shared between the sync endpoint and GET /api/v1/users/{id}. createdAt
// and updatedAt are required here to match the backend UserData contract.
@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    required String id,
    required String userName,
    required String email,
    required bool isAnonymous,
    required bool isDeleted,
    required DateTime createdAt,
    required DateTime updatedAt,
    @Default(0) int goldAmount,
    @Default(0) int expAmount,
    @Default(0) int silverAmount,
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
    @Default(false) bool hasCompletedChecklist,
    AvatarClass? avatarClass,
    OnboardingGender? gender,
    int? birthYear,
    String? profilePictureFilename,
  }) = _UserDto;

  factory UserDto.fromJson(Map<String, Object?> json) =>
      _$UserDtoFromJson(json);
}
