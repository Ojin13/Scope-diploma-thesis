import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/base_model.dart';
import 'package:scope_core/layers/domain/models/onboarding/onboarding_enums.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'app_user.freezed.dart';

@freezed
abstract class AppUser with _$AppUser implements BaseModel {
  factory AppUser({
    required String id,
    required String userName,
    required bool isAnonymous,
    required String email,
    required bool isDeleted,
    required int goldAmount,
    required int expAmount,
    @Default(0) int silverAmount,
    @Default(0) int armor,
    @Default(0) int strength,
    @Default(0) int intelligence,
    @Default(0) int speed,
    @Default(0) int luck,
    @Default(0) int vitality,
    AvatarClass? avatarClass,
    @Default(50) int realLifeStrength,
    @Default(50) int realLifeIntelligence,
    @Default(50) int realLifeSocial,
    @Default(50) int realLifeVitality,
    @Default(50) int realLifeClarity,
    @Default(50) int realLifeCharisma,
    @Default(50) int realLifeWillpower,
    @Default(false) bool hasCompletedChecklist,
    OnboardingGender? gender,
    int? birthYear,
    String? profilePictureFilename,
    DateTime? createdAt,
    DateTime? updatedAtUtc,

    // Apple's team-scoped user id for credential state checks. Client-side
    // only, refreshed from Apple on each sign-in. Firebase Auth owns the
    // Apple to user link, so the backend has no use for this value.
    String? appleUserIdentifier,

    // Per-device mirror of the server's User.ResetAt (UTC). Client-side
    // only, never sent on outbound UserDto. Sent back on each sync as
    // clientResetAtUtc so the backend can spot a stale device and reply
    // with 409 RESET_REQUIRED.
    DateTime? lastResetAtUtc,
  }) = _AppUser;
  AppUser._({DateTime? createdAt, DateTime? updatedAtUtc})
    : createdAt = createdAt ?? MockableDate.localNow(),
      updatedAtUtc = updatedAtUtc ?? MockableDate.utcNow();

  factory AppUser.empty(String id) {
    return AppUser(
      id: id,
      userName: '',
      isAnonymous: true,
      email: '',
      isDeleted: false,
      goldAmount: 0,
      expAmount: 0,
    );
  }

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAtUtc;
}
