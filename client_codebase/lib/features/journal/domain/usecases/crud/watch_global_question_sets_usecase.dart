import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_guided_journal_repository.dart';
import 'package:scope/features/journal/domain/models/guided_journal_question_set.dart';
import 'package:scope/features/journal/domain/repository/guided_journal_question_set_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

// emits question sets that are not tied to any premade goal
@injectable
class WatchGlobalQuestionSetsUsecase {
  WatchGlobalQuestionSetsUsecase(
    this._questionSetRepository,
    this._premadeGoalGuidedJournalRepository,
  );

  final GuidedJournalQuestionSetRepository _questionSetRepository;
  final PremadeGoalGuidedJournalRepository _premadeGoalGuidedJournalRepository;

  Result<Stream<List<GuidedJournalQuestionSet>>> call() {
    final questionSetResult = _questionSetRepository.getStream();
    if (questionSetResult is Failure) {
      final message = questionSetResult.getFailureMessage()!;
      LoggerService.logError('Failed to get question sets stream', message);
      return Failure(message);
    }

    final promptResult = _premadeGoalGuidedJournalRepository.getStream();
    if (promptResult is Failure) {
      final message = promptResult.getFailureMessage()!;
      LoggerService.logError(
        'Failed to get premade goal guided journals stream',
        message,
      );
      return Failure(message);
    }

    final questionSetStream = questionSetResult.getValue()!;
    final promptStream = promptResult.getValue()!;

    final combinedStream = CombineLatestStream.combine2(
      questionSetStream,
      promptStream,
      _filterGlobalSets,
    );

    return Success(combinedStream);
  }

  List<GuidedJournalQuestionSet> _filterGlobalSets(
    List<GuidedJournalQuestionSet> allSets,
    List<PremadeGoalGuidedJournal> prompts,
  ) {
    final goalLinkedIds = prompts
        .map((p) => p.guidedJournalQuestionSetId)
        .toSet();
    return allSets.where((s) => !goalLinkedIds.contains(s.id)).toList();
  }
}
