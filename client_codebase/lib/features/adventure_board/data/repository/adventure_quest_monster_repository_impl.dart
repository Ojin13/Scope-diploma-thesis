import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_monster_source_factory.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest_monster.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_monster_repository.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_monster_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: AdventureQuestMonsterRepository)
class AdventureQuestMonsterRepositoryImpl
    extends
        MultiSourceRepository<
          AdventureQuestMonster,
          AdventureQuestMonstersTableData
        >
    implements AdventureQuestMonsterRepository {
  AdventureQuestMonsterRepositoryImpl(
    AdventureQuestMonsterDao adventureQuestMonsterDao,
  ) : _dao = adventureQuestMonsterDao,
      super(
        localDbDataSource: AdventureQuestMonsterSourceFactory.createSource(
          adventureQuestMonsterDao,
        ),
      );

  final AdventureQuestMonsterDao _dao;

  @override
  Future<Result<void>> deleteByQuestId(String questId) async {
    try {
      await _dao.softDeleteByQuestId(questId);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete monsters for quest';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<int> hardDeleteOlderThan(DateTime cutoff) =>
      _dao.hardDeleteOlderThan(cutoff);
}
