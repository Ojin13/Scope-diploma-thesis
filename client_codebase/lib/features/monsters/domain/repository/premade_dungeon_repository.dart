import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope_core/scope_core.dart';

abstract class PremadeDungeonRepository extends BaseRepository<PremadeDungeon> {
  // hydrated with required premade habit ids
  Result<Stream<PremadeDungeon?>> watchHydratedById(String dungeonId);
}
