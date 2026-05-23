import 'package:scope/features/monsters/domain/models/premade_dungeon_monster.dart';
import 'package:scope_core/scope_core.dart';

abstract class PremadeDungeonMonsterRepository
    extends BaseRepository<PremadeDungeonMonster> {
  Future<Result<List<PremadeDungeonMonster>>> getByEncounterId(
    String encounterId,
  );
}
