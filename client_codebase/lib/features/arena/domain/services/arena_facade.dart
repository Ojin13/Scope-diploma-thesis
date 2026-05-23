import 'package:injectable/injectable.dart';
import 'package:scope/features/arena/domain/usecases/buy_arena_entry_usecase.dart';
import 'package:scope/features/arena/domain/usecases/get_arena_charges_usecase.dart';
import 'package:scope/features/arena/domain/usecases/get_arena_fight_history_usecase.dart';
import 'package:scope/features/arena/domain/usecases/matchmake_arena_opponent_usecase.dart';
import 'package:scope/features/arena/domain/usecases/record_arena_fight_usecase.dart';
import 'package:scope/features/battle/domain/usecases/crud/start_pvp_battle_usecase.dart';

@injectable
class ArenaFacade {
  ArenaFacade(
    this.matchmakeArenaOpponent,
    this.getArenaCharges,
    this.getArenaFightHistory,
    this.recordArenaFight,
    this.startPvpBattle,
    this.buyArenaEntry,
  );

  final MatchmakeArenaOpponentUseCase matchmakeArenaOpponent;
  final GetArenaChargesUseCase getArenaCharges;
  final GetArenaFightHistoryUseCase getArenaFightHistory;
  final RecordArenaFightUseCase recordArenaFight;
  final StartPvpBattleUseCase startPvpBattle;
  final BuyArenaEntryUseCase buyArenaEntry;
}
