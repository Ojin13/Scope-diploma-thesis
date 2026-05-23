import 'package:scope/features/leaderboard/domain/models/leaderboard_page_result.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope/features/leaderboard/domain/models/user_rank.dart';
import 'package:scope_core/utils/result.dart';

abstract class LeaderboardRepository {
  Future<Result<LeaderboardPageResult>> getLeaderboardPage({
    required int offset,
    required int limit,
  });

  Future<Result<UserRank>> getMyRank();

  Future<Result<UserEquipmentProfile>> getUserEquipment(String userId);
}
