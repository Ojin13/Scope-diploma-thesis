import 'package:injectable/injectable.dart';
import 'package:scope/features/journal/data/data_source_factories/guided_journal_question_set_source_factory.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/repository/guided_journal_question_set_repository.dart';
import 'package:scope_core/layers/data/local/daos/journal/guided_journal_question_set_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';

@LazySingleton(as: GuidedJournalQuestionSetRepository)
class GuidedJournalQuestionSetRepositoryImpl
    extends
        MultiSourceRepository<
          GuidedJournalQuestionSet,
          GuidedJournalQuestionSetsTableData
        >
    implements GuidedJournalQuestionSetRepository {
  GuidedJournalQuestionSetRepositoryImpl(
    GuidedJournalQuestionSetDao dao,
  ) : super(
        localDbDataSource: GuidedJournalQuestionSetSourceFactory.createSource(
          dao,
        ),
      );
}
