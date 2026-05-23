import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/domain/models/leaderboard_page_result.dart';
import 'package:scope/features/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetLeaderboardPageUseCase {
  GetLeaderboardPageUseCase(this._repository);

  final LeaderboardRepository _repository;

  Future<Result<LeaderboardPageResult>> call({
    required int offset,
    required int limit,
  }) async {
    try {
      return await _repository.getLeaderboardPage(offset: offset, limit: limit);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch leaderboard page';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
