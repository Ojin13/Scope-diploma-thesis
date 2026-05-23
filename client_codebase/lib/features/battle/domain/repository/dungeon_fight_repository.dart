import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope_core/scope_core.dart';

abstract class DungeonFightRepository extends BaseRepository<DungeonFight> {
  Result<Stream<List<DungeonFight>>> watchByDungeonId(String dungeonId);

  Future<Result<DungeonFight?>> getByDungeonId(String dungeonId);
}
