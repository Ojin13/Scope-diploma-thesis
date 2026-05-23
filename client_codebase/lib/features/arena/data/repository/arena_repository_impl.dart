import 'package:injectable/injectable.dart';
import 'package:scope/features/arena/domain/models/arena_opponent_profile.dart';
import 'package:scope/features/arena/domain/repository/arena_repository.dart';
import 'package:scope/features/leaderboard/data/mappers/user_equipment_mapper.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: ArenaRepository)
class ArenaRepositoryImpl implements ArenaRepository {
  ArenaRepositoryImpl(this._remoteDataSource);

  final RemoteDbDataSource _remoteDataSource;

  @override
  Future<Result<UserEquipmentProfile>> matchmake() async {
    final result = await _remoteDataSource.getArenaMatchmake();

    switch (result) {
      case Success(:final value):
        return Success(value.toDomain());
      case Failure(:final message, :final errorCode):
        LoggerService.logError(
          'Failed to matchmake arena opponent',
          message,
        );
        return Failure(message, errorCode: errorCode);
    }
  }

  @override
  Future<Result<Map<String, ArenaOpponentProfile>>> getBatchOpponentProfiles(
    List<String> userIds,
  ) async {
    if (userIds.isEmpty) {
      return const Success({});
    }

    final result = await _remoteDataSource.getBatchUsers(userIds);

    switch (result) {
      case Success(:final value):
        final profileMap = <String, ArenaOpponentProfile>{
          for (final user in value.users)
            user.id: ArenaOpponentProfile(
              id: user.id,
              userName: user.userName,
              expAmount: user.expAmount,
              avatarClass: user.avatarClass,
              profilePictureFilename: user.profilePictureFilename,
            ),
        };
        return Success(profileMap);
      case Failure(:final message, :final errorCode):
        LoggerService.logError(
          'Failed to fetch batch opponent profiles',
          message,
        );
        return Failure(message, errorCode: errorCode);
    }
  }
}
