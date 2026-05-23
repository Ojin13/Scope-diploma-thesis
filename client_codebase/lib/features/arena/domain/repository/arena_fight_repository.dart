import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope_core/scope_core.dart';

abstract class ArenaFightRepository extends BaseRepository<ArenaFight> {
  Future<int> hardDeleteOlderThan(DateTime cutoff);
}
