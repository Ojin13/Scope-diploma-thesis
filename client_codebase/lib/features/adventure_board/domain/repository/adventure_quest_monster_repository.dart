import 'package:scope/features/adventure_board/domain/models/adventure_quest_monster.dart';
import 'package:scope_core/scope_core.dart';

abstract class AdventureQuestMonsterRepository
    extends BaseRepository<AdventureQuestMonster> {
  Future<Result<void>> deleteByQuestId(String questId);

  Future<int> hardDeleteOlderThan(DateTime cutoff);
}
