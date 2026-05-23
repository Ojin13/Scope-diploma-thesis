import 'package:injectable/injectable.dart';
import 'package:scope/features/arena/domain/repository/arena_repository.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class MatchmakeArenaOpponentUseCase {
  MatchmakeArenaOpponentUseCase(this._arenaRepository);

  final ArenaRepository _arenaRepository;

  Future<Result<UserEquipmentProfile>> call() async {
    try {
      return await _arenaRepository.matchmake();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to matchmake arena opponent';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
