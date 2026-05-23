import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';
import 'package:scope/features/battle/domain/models/turn_result.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_pvp_battle_usecase.dart';
import 'package:scope_core/services/logger_service.dart';

// Runs a PvP fight between two avatars and returns the result. Thin wrapper around
// PvpBattleSetup.runFight so the Bloc does not directly instantiate engine classes.
@injectable
class RunPvpFightUseCase {
  TurnResult call({
    required BattleUnit playerAvatar,
    required BattleUnit opponentAvatar,
  }) {
    try {
      final setup = PvpBattleSetup(
        playerAvatar: playerAvatar,
        opponentAvatar: opponentAvatar,
      );
      return setup.runFight();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to run PvP fight', e, stackTrace);
      rethrow;
    }
  }
}
