import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_monster_repository.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart';
import 'package:scope/features/arena/domain/repository/arena_fight_repository.dart';
import 'package:scope/features/shop/domain/repository/daily_shop_item_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// Hard-deletes ephemeral regenerating entities (DailyShopItem,
// AdventureQuest, ArenaFight) older than ephemeralEntityRetention. Mirrors
// the backend's HardDeleteOlderThanAsync.
//
// Cutoff uses MockableDate.localNow() - these entities store createdAt
// in local time.
//
// Never call mid-session before sync - backend must first receive any
// pending isDeleted=true uploads. Safe at app start (before first sync)
// or immediately after a successful sync.
@injectable
class CleanupEphemeralEntitiesUseCase implements UseCase<void, NoParams> {
  CleanupEphemeralEntitiesUseCase(
    this._dailyShopItemRepository,
    this._adventureQuestMonsterRepository,
    this._adventureQuestRepository,
    this._arenaFightRepository,
  );

  final DailyShopItemRepository _dailyShopItemRepository;
  final AdventureQuestMonsterRepository _adventureQuestMonsterRepository;
  final AdventureQuestRepository _adventureQuestRepository;
  final ArenaFightRepository _arenaFightRepository;

  @override
  Future<Result<void>> call(NoParams params) async {
    try {
      final cutoff = MockableDate.localNow().subtract(
        ephemeralEntityRetention,
      );
      final shopCount = await _dailyShopItemRepository.hardDeleteOlderThan(
        cutoff,
      );
      // Monsters MUST be deleted before quests - adventure_quest_monsters
      // has a non-cascading FK to adventure_quests, and SQLite enforces it
      // (PRAGMA foreign_keys = ON). Soft-deleted monster tombstones still
      // exist as live FK references, so deleting the parent quest first
      // would fail with a constraint violation. The matching cutoff catches
      // both because monsters are inserted in the same transaction as their
      // parent quest and share the same `createdAt`.
      final monsterCount = await _adventureQuestMonsterRepository
          .hardDeleteOlderThan(cutoff);
      final questCount = await _adventureQuestRepository.hardDeleteOlderThan(
        cutoff,
      );
      final fightCount = await _arenaFightRepository.hardDeleteOlderThan(
        cutoff,
      );
      LoggerService.logDebug(
        'Ephemeral cleanup: shop=$shopCount monsters=$monsterCount quests=$questCount fights=$fightCount',
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to clean up ephemeral entities';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
