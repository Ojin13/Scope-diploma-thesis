import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/journal/data/mappers/guided_journal_question_set_mapper.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/journal/guided_journal_question_set_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/journal/guided_journal_question_sets_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class GuidedJournalQuestionSetSourceFactory {
  static String dataSourceKey = 'guided_journal_question_set';

  static LocalDbDataSource<
    GuidedJournalQuestionSet,
    GuidedJournalQuestionSetsTableData
  >
  createSource(
    GuidedJournalQuestionSetDao dao,
  ) {
    return LocalDbDataSource<
      GuidedJournalQuestionSet,
      GuidedJournalQuestionSetsTableData
    >(
      localSourceDao:
          dao
              as BaseDao<
                GuidedJournalQuestionSetsTable,
                GuidedJournalQuestionSetsTableData
              >,
      toEntity: GuidedJournalQuestionSetMapper.toEntity,
      toDomain: GuidedJournalQuestionSetMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: 'guided_journal_question_set',
    );
  }
}
