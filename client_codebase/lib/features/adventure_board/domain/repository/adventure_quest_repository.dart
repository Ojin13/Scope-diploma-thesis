import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope_core/scope_core.dart';

abstract class AdventureQuestRepository extends BaseRepository<AdventureQuest> {
  Future<int> hardDeleteOlderThan(DateTime cutoff);
}
