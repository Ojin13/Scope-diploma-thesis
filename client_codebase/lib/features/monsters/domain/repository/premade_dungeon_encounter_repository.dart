import 'package:scope/features/monsters/domain/models/premade_dungeon_encounter.dart';
import 'package:scope_core/scope_core.dart';

abstract class PremadeDungeonEncounterRepository
    extends BaseRepository<PremadeDungeonEncounter> {
  Future<Result<List<PremadeDungeonEncounter>>> getByDungeonId(
    String dungeonId,
  );
}
