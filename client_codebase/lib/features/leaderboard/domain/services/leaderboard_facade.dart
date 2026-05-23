import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/domain/usecases/get_leaderboard_page_usecase.dart';
import 'package:scope/features/leaderboard/domain/usecases/get_my_rank_usecase.dart';
import 'package:scope/features/leaderboard/domain/usecases/get_user_equipment_usecase.dart';

@injectable
class LeaderboardFacade {
  LeaderboardFacade(
    this.getLeaderboardPage,
    this.getMyRank,
    this.getUserEquipment,
  );

  final GetLeaderboardPageUseCase getLeaderboardPage;
  final GetMyRankUseCase getMyRank;
  final GetUserEquipmentUseCase getUserEquipment;
}
