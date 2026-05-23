import 'dart:math';

import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope_core/layers/data/local/daos/users/user_dao.dart';
import 'package:scope_core/layers/data/local/data_source_factories/user_source_factory.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/mappers/user_mapper.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: UserRepository)
class UserRepositoryImpl extends MultiSourceRepository<AppUser, UsersTableData>
    implements UserRepository {
  UserRepositoryImpl(
    UserDao userDao,
    RemoteDbDataSource remoteSource,
    this.authRepository,
    this.encryptionService,
  ) : _userDao = userDao,
      super(
        localDbDataSource: UserSourceFactory.createSource(userDao),
        remoteDbDataSource: remoteSource,
      );

  final AuthRepository authRepository;
  final EncryptionService encryptionService;

  // Used for local-only column writes that skip the sync pipeline
  // (e.g. lastResetAtUtc, which must not flip needsSync to true).
  final UserDao _userDao;

  // Dedupes in-flight fetchUserById calls.
  final Set<String> _fetchingUserIds = {};

  @override
  final BehaviorSubject<Map<String, AppUser>> userCache =
      BehaviorSubject<Map<String, AppUser>>.seeded({});

  @override
  bool isFetchingUser(String userId) => _fetchingUserIds.contains(userId);

  @override
  Future<Result<AppUser>> fetchCurrentUser() async {
    if (remoteDbDataSource == null) {
      return const Failure('No remote data source available');
    }

    try {
      final remoteResult = await remoteDbDataSource!.getCurrentUser();
      switch (remoteResult) {
        case Success(:final value):
          return Success(UserMapper.fromDto(value));
        case Failure(:final message, :final errorCode):
          LoggerService.logError(
            'Failed to fetch current user from remote',
            message,
          );
          return Failure(message, errorCode: errorCode);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch current user from remote source';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<AppUser?>> fetchUserById(String id) async {
    try {
      if (userCache.value.containsKey(id)) {
        return Success(userCache.value[id]);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch user from cache';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }

    if (_fetchingUserIds.contains(id)) {
      // Already in progress.
      return const Success(null);
    }

    _fetchingUserIds.add(id);

    try {
      if (remoteDbDataSource == null) {
        _fetchingUserIds.clear();
        return const Failure('No remote data source available');
      }

      final remoteResult = await remoteDbDataSource!.getUserById(id);

      switch (remoteResult) {
        case Success(:final value):
          {
            final user = UserMapper.fromDto(value);
            final updatedCache = Map<String, AppUser>.from(userCache.value);
            updatedCache[id] = user;

            userCache.add(updatedCache);

            _fetchingUserIds.remove(id);
            return Success(user);
          }
        case Failure(:final message):
          {
            _fetchingUserIds.remove(id);
            return Failure(message);
          }
      }
    } on Exception catch (e, stackTrace) {
      _fetchingUserIds.remove(id);
      const msg = 'Failed to fetch user from remote source';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<AppUser?>> getCurrentUser() async {
    final userIdResult = authRepository.getCurrentUserId();

    switch (userIdResult) {
      case Success(:final value):
        if (value == null) {
          return const Success(null);
        }
        final userResult = await getById(value);
        return userResult;
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<AppUser>> createUserWithRecoveryCode(
    AppUser user,
    String encryptedEncryptionKey,
    String hmacKey,
  ) async {
    if (!user.isAnonymous) {
      final remoteResult = await createUserRemote(
        user,
        encryptedEncryptionKey,
        hmacKey,
      );
      if (remoteResult is Failure<void>) {
        return Failure(
          'Failed to create user remotely',
          errorCode: remoteResult.errorCode,
        );
      }
    }

    // Server already persisted the row (non-anonymous) or never will
    // (anonymous, receive-only). Skipping needsSync avoids a stale-row
    // guard false-positive on the first sync.
    return create(user, needsSync: false);
  }

  @override
  Future<Result<void>> createUserRemote(
    AppUser user,
    String encryptedEncryptionKey,
    String hmacKey,
  ) async {
    final remoteResult = await remoteDbDataSource!.createUser(
      email: user.email,
      username: user.userName,
      isAnonymous: user.isAnonymous,
      profilePictureFilename: user.profilePictureFilename,
      id: user.id,
      encryptedEncryptionKey: encryptedEncryptionKey,
      hmacKey: hmacKey,
      gender: user.gender,
      birthYear: user.birthYear,
    );

    return switch (remoteResult) {
      Success() => const Success(null),
      Failure(:final errorCode) => Failure(
        'Failed to create user',
        errorCode: errorCode,
      ),
    };
  }

  @override
  Future<Result<String>> fetchHmacKey() async {
    if (remoteDbDataSource == null) {
      return const Failure('No remote data source available');
    }

    final result = await remoteDbDataSource!.getHmacKey();

    switch (result) {
      case Success(:final value):
        return Success(value.hmacKey);
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<AppUser>> grantGold(int amount) async {
    final currentUserResult = await getCurrentUser();

    switch (currentUserResult) {
      case Success(:final value):
        if (value == null) {
          return const Failure('No current user found');
        }

        final newGoldAmount = max(0, value.goldAmount + amount);

        final updatedUser = value.copyWith(goldAmount: newGoldAmount);

        return update(updatedUser);
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<AppUser>> setGoldAmount(int amount) async {
    final currentUserResult = await getCurrentUser();

    switch (currentUserResult) {
      case Success(:final value):
        if (value == null) {
          return const Failure('No current user found');
        }

        final updatedUser = value.copyWith(goldAmount: max(0, amount));

        return update(updatedUser);
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<AppUser>> grantSilver(int amount) async {
    final currentUserResult = await getCurrentUser();

    switch (currentUserResult) {
      case Success(:final value):
        if (value == null) {
          return const Failure('No current user found');
        }

        final newSilverAmount = max(0, value.silverAmount + amount);

        final updatedUser = value.copyWith(silverAmount: newSilverAmount);

        return update(updatedUser);
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<AppUser>> setSilverAmount(int amount) async {
    final currentUserResult = await getCurrentUser();

    switch (currentUserResult) {
      case Success(:final value):
        if (value == null) {
          return const Failure('No current user found');
        }

        final updatedUser = value.copyWith(silverAmount: max(0, amount));

        return update(updatedUser);
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<AppUser>> grantExp(int amount) async {
    final currentUserResult = await getCurrentUser();

    switch (currentUserResult) {
      case Success(:final value):
        if (value == null) {
          return const Failure('No current user found');
        }

        final newExpAmount = max(0, value.expAmount + amount);

        // Local EXP delta before sync. The server reconciles via the
        // GrantReward user event. If these numbers stop matching after a
        // sync round-trip, the event isn't landing.
        LoggerService.logDebug(
          'grantExp: delta=$amount local ${value.expAmount}->$newExpAmount',
        );

        final updatedUser = value.copyWith(expAmount: newExpAmount);

        return update(updatedUser);
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<AppUser>> setExpAmount(int amount) async {
    final currentUserResult = await getCurrentUser();

    switch (currentUserResult) {
      case Success(:final value):
        if (value == null) {
          return const Failure('No current user found');
        }

        final updatedUser = value.copyWith(expAmount: max(0, amount));

        return update(updatedUser);
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<AppUser>> setChecklistCompleted() async {
    final currentUserResult = await getCurrentUser();

    switch (currentUserResult) {
      case Success(:final value):
        if (value == null) {
          return const Failure('No current user found');
        }

        final updatedUser = value.copyWith(hasCompletedChecklist: true);

        return update(updatedUser);
      case Failure(:final message):
        return Failure(message);
    }
  }

  @override
  Future<Result<void>> setCurrentUserLastResetAtUtc(DateTime? value) async {
    try {
      await _userDao.setCurrentUserLastResetAtUtc(value);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to set lastResetAtUtc on local user row';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
