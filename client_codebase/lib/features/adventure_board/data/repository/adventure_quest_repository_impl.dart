import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/data/data_source_factories/adventure_quest_source_factory.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart';
import 'package:scope_core/layers/data/local/daos/adventure_board/adventure_quest_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';

@LazySingleton(as: AdventureQuestRepository)
class AdventureQuestRepositoryImpl
    extends MultiSourceRepository<AdventureQuest, AdventureQuestsTableData>
    implements AdventureQuestRepository {
  AdventureQuestRepositoryImpl(AdventureQuestDao adventureQuestDao)
    : _dao = adventureQuestDao,
      super(
        localDbDataSource: AdventureQuestSourceFactory.createSource(
          adventureQuestDao,
        ),
      );

  final AdventureQuestDao _dao;

  @override
  Future<int> hardDeleteOlderThan(DateTime cutoff) =>
      _dao.hardDeleteOlderThan(cutoff);
}
