import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/data/mappers/leaderboard_entry_mapper.dart';
import 'package:scope/features/leaderboard/data/mappers/user_equipment_mapper.dart';
import 'package:scope/features/leaderboard/domain/models/leaderboard_page_result.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope/features/leaderboard/domain/models/user_rank.dart';
import 'package:scope/features/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: LeaderboardRepository)
class LeaderboardRepositoryImpl implements LeaderboardRepository {
  LeaderboardRepositoryImpl(this._remoteDataSource, this._userRepository);

  final RemoteDbDataSource _remoteDataSource;
  final UserRepository _userRepository;

  @override
  Future<Result<LeaderboardPageResult>> getLeaderboardPage({
    required int offset,
    required int limit,
  }) async {
    final result = await _remoteDataSource.getLeaderboard(
      offset: offset,
      limit: limit,
    );

    switch (result) {
      case Success(:final value):
        final entries = value.entries.map((dto) => dto.toDomain()).toList();

        final currentCache = Map<String, dynamic>.from(
          _userRepository.userCache.value,
        );
        for (final dto in value.entries) {
          currentCache[dto.id] = dto.toAppUserStub();
        }
        _userRepository.userCache.add(currentCache.cast());

        return Success(
          LeaderboardPageResult(
            entries: entries,
            totalCount: value.totalCount,
          ),
        );
      case Failure(:final message, :final errorCode):
        LoggerService.logError(
          'Failed to fetch leaderboard page (offset: $offset)',
          message,
        );
        return Failure(message, errorCode: errorCode);
    }
  }

  @override
  Future<Result<UserRank>> getMyRank() async {
    final result = await _remoteDataSource.getMyLeaderboardRank();

    switch (result) {
      case Success(:final value):
        return Success(
          UserRank(rank: value.rank, totalPlayers: value.totalPlayers),
        );
      case Failure(:final message, :final errorCode):
        LoggerService.logError('Failed to fetch user rank', message);
        return Failure(message, errorCode: errorCode);
    }
  }

  @override
  Future<Result<UserEquipmentProfile>> getUserEquipment(String userId) async {
    final result = await _remoteDataSource.getUserEquipment(userId);

    switch (result) {
      case Success(:final value):
        return Success(value.toDomain());
      case Failure(:final message, :final errorCode):
        LoggerService.logError(
          'Failed to fetch user equipment (userId: $userId)',
          message,
        );
        return Failure(message, errorCode: errorCode);
    }
  }
}
