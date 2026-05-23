import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/goals/data/mappers/premade_goal_guided_journal_mapper.dart';
import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_guided_journal_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/goals/premade_goal_guided_journals_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class PremadeGoalGuidedJournalSourceFactory {
  static String dataSourceKey = 'premade_goal_guided_journal';

  static LocalDbDataSource<
    PremadeGoalGuidedJournal,
    PremadeGoalGuidedJournalsTableData
  >
  createSource(
    PremadeGoalGuidedJournalDao dao,
  ) {
    return LocalDbDataSource<
      PremadeGoalGuidedJournal,
      PremadeGoalGuidedJournalsTableData
    >(
      localSourceDao:
          dao
              as BaseDao<
                PremadeGoalGuidedJournalsTable,
                PremadeGoalGuidedJournalsTableData
              >,
      toEntity: PremadeGoalGuidedJournalMapper.toEntity,
      toDomain: PremadeGoalGuidedJournalMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'premade_goal_guided_journal',
    );
  }
}
