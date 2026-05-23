import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_guided_journal_source_factory.dart';
import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_guided_journal_repository.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/repository/guided_journal_question_set_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_guided_journal_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: PremadeGoalGuidedJournalRepository)
class PremadeGoalGuidedJournalRepositoryImpl
    extends
        MultiSourceRepository<
          PremadeGoalGuidedJournal,
          PremadeGoalGuidedJournalsTableData
        >
    implements PremadeGoalGuidedJournalRepository {
  PremadeGoalGuidedJournalRepositoryImpl(
    PremadeGoalGuidedJournalDao dao,
    this._questionSetRepository,
  ) : super(
        localDbDataSource: PremadeGoalGuidedJournalSourceFactory.createSource(
          dao,
        ),
      );

  final GuidedJournalQuestionSetRepository _questionSetRepository;

  @override
  Result<Stream<Map<String, List<PremadeGoalGuidedJournal>>>>
  getHydratedStreamByGoalId() {
    try {
      final guidedJournalStream = getStream().getValue();
      final questionSetStream = _questionSetRepository.getStream().getValue();

      if (guidedJournalStream == null || questionSetStream == null) {
        const msg =
            'Failed to fetch streams for premade guided journal hydration';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final hydratedGuidedJournalStream = CombineLatestStream.combine2(
        guidedJournalStream,
        questionSetStream,
        _buildGuidedJournalsByGoalId,
      );

      return Success(hydratedGuidedJournalStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create hydrated premade guided journal stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Map<String, List<PremadeGoalGuidedJournal>> _buildGuidedJournalsByGoalId(
    List<PremadeGoalGuidedJournal> guidedJournals,
    List<GuidedJournalQuestionSet> questionSets,
  ) {
    final questionSetMap = {
      for (final qs in questionSets) qs.id: qs,
    };

    final guidedJournalsByGoalId = <String, List<PremadeGoalGuidedJournal>>{};

    for (final guidedJournal in guidedJournals) {
      if (guidedJournal.isDeleted) continue;
      final hydrated = guidedJournal.copyWith(
        questionSet: questionSetMap[guidedJournal.guidedJournalQuestionSetId],
      );
      guidedJournalsByGoalId
          .putIfAbsent(hydrated.premadeGoalId, () => [])
          .add(hydrated);
    }

    return guidedJournalsByGoalId;
  }
}
