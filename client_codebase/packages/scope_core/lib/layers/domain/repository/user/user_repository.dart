import 'package:rxdart/rxdart.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/repository/base_repository.dart';

import 'package:scope_core/utils/result.dart';

abstract class UserRepository extends BaseRepository<AppUser> {
  final userCache = BehaviorSubject<Map<String, AppUser>>.seeded({});
  Future<Result<AppUser?>> getCurrentUser();

  // GET /api/v1/users/current. Unlike fetchUserById (public summary only),
  // this carries private fields (gold, combat stats, real-life stats,
  // checklist flag, gender, birth year) so the local row is complete right
  // after login, before sync has a chance to run.
  Future<Result<AppUser>> fetchCurrentUser();

  Future<Result<AppUser?>> fetchUserById(String userId);
  bool isFetchingUser(String userId);
  Future<Result<AppUser>> createUserWithRecoveryCode(
    AppUser user,
    String encryptedEncryptionKey,
    String hmacKey,
  );
  Future<Result<void>> createUserRemote(
    AppUser user,
    String encryptedEncryptionKey,
    String hmacKey,
  );

  Future<Result<String>> fetchHmacKey();

  // Amount can be positive or negative. Total cannot go below zero.
  Future<Result<AppUser>> grantGold(int amount);

  Future<Result<AppUser>> setGoldAmount(int amount);

  // Amount can be positive or negative. Total cannot go below zero.
  Future<Result<AppUser>> grantSilver(int amount);

  Future<Result<AppUser>> setSilverAmount(int amount);

  // Amount can be positive or negative. Total cannot go below zero.
  Future<Result<AppUser>> grantExp(int amount);

  Future<Result<AppUser>> setExpAmount(int amount);

  Future<Result<AppUser>> setChecklistCompleted();

  // Writes the server's User.ResetAt to the local user row. Called after
  // a remote reset (from the 409 body) and after every successful sync
  // (from the response's serverResetAtUtc) so the next sync's
  // clientResetAtUtc stays aligned with the server. Client-local only.
  Future<Result<void>> setCurrentUserLastResetAtUtc(DateTime? value);
}
