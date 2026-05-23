import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/domain/models/user_rank.dart';
import 'package:scope/features/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetMyRankUseCase {
  GetMyRankUseCase(this._repository);

  final LeaderboardRepository _repository;

  Future<Result<UserRank>> call() async {
    try {
      return await _repository.getMyRank();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch my leaderboard rank';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
