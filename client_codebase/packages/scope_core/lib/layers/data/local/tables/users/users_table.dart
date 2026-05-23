import 'package:drift/drift.dart';
import 'package:scope_core/layers/data/local/tables/base_table.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/onboarding/onboarding_enums.dart';

class UsersTable extends BaseTable {
  TextColumn get userName => text()();
  BoolColumn get isAnonymous => boolean()();
  TextColumn get email => text()();
  TextColumn get profilePictureFilename => text().nullable()();
  IntColumn get goldAmount => integer().withDefault(const Constant(0))();
  IntColumn get expAmount => integer().withDefault(const Constant(0))();
  IntColumn get silverAmount => integer().withDefault(const Constant(0))();
  IntColumn get armor => integer().withDefault(const Constant(0))();
  IntColumn get strength => integer().withDefault(const Constant(0))();
  IntColumn get intelligence => integer().withDefault(const Constant(0))();
  IntColumn get speed => integer().withDefault(const Constant(0))();
  IntColumn get luck => integer().withDefault(const Constant(0))();
  IntColumn get vitality => integer().withDefault(const Constant(0))();
  IntColumn get realLifeStrength => integer().withDefault(const Constant(50))();
  IntColumn get realLifeIntelligence =>
      integer().withDefault(const Constant(50))();
  IntColumn get realLifeSocial => integer().withDefault(const Constant(50))();
  IntColumn get realLifeVitality => integer().withDefault(const Constant(50))();
  IntColumn get realLifeClarity => integer().withDefault(const Constant(50))();
  IntColumn get realLifeCharisma => integer().withDefault(const Constant(50))();
  IntColumn get realLifeWillpower =>
      integer().withDefault(const Constant(50))();
  TextColumn get avatarClass => textEnum<AvatarClass>().nullable()();
  BoolColumn get hasCompletedChecklist =>
      boolean().withDefault(const Constant(false))();
  TextColumn get gender => textEnum<OnboardingGender>().nullable()();
  IntColumn get birthYear => integer().nullable()();

  // Sign-in-with-Apple subject identifier. Client-local only, never
  // synced or exposed on any DTO. Used by the anonymous account linking
  // flow to recognise an Apple account on reinstall.
  TextColumn get appleUserIdentifier => text().nullable()();

  // Per-device copy of the server's last-known User.ResetAt in UTC.
  // Sent on every sync request as clientResetAtUtc. The backend returns
  // 409 RESET_REQUIRED if this is behind its own User.ResetAt. Written
  // from the sync response on success or the 409 body on remote reset.
  // Null means this device has never seen a reset. Client-local only,
  // must never appear on an outbound UserDto - the server value wins.
  DateTimeColumn get lastResetAtUtc => dateTime().nullable()();
}
