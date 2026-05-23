import 'package:injectable/injectable.dart';
import 'package:scope/features/arena/domain/models/arena_fight_history_entry.dart';
import 'package:scope/features/arena/domain/models/arena_opponent_profile.dart';
import 'package:scope/features/arena/domain/repository/arena_fight_repository.dart';
import 'package:scope/features/arena/domain/repository/arena_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetArenaFightHistoryUseCase {
  GetArenaFightHistoryUseCase(
    this._arenaFightRepository,
    this._arenaRepository,
  );

  final ArenaFightRepository _arenaFightRepository;
  final ArenaRepository _arenaRepository;

  Future<Result<List<ArenaFightHistoryEntry>>> call() async {
    final fightsResult = await _arenaFightRepository.getSnapshot();

    switch (fightsResult) {
      case Success(:final value):
        if (value.isEmpty) {
          return const Success([]);
        }

        final opponentIds = value.map((f) => f.opponentId).toSet().toList();

        final profilesResult = await _arenaRepository.getBatchOpponentProfiles(
          opponentIds,
        );

        final profileMap = switch (profilesResult) {
          Success(:final value) => value,
          Failure(:final message) => () {
            LoggerService.logError(
              'Failed to fetch opponent profiles for fight history',
              message,
              StackTrace.current,
            );
            return <String, ArenaOpponentProfile>{};
          }(),
        };

        final fights = value.toList()
          ..sort(
            (a, b) => b.createdAt.compareTo(a.createdAt),
          );

        final entries = fights.map((fight) {
          final profile = profileMap[fight.opponentId];
          return ArenaFightHistoryEntry(
            fightId: fight.id,
            opponentId: fight.opponentId,
            opponentName: profile?.userName ?? 'Unknown',
            isVictory: fight.isVictory,
            numberOfTurns: fight.numberOfTurns,
            fightDate: fight.createdAt,
            opponentAvatarClass: profile?.avatarClass,
            opponentProfilePictureFilename: profile?.profilePictureFilename,
            opponentExpAmount: profile?.expAmount ?? 0,
          );
        }).toList();

        return Success(entries);

      case Failure(:final message):
        LoggerService.logError(
          'Failed to fetch arena fights for history',
          message,
          StackTrace.current,
        );
        return Failure(message);
    }
  }
}
