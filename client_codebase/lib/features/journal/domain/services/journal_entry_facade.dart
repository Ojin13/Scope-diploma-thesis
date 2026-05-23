import 'package:injectable/injectable.dart';
import 'package:scope/features/journal/domain/usecases/analyze_journal_entry_stats_usecase.dart';
import 'package:scope/features/journal/domain/usecases/crud/create_journal_entry_usecase.dart';
import 'package:scope/features/journal/domain/usecases/crud/delete_journal_entry_usecase.dart';
import 'package:scope/features/journal/domain/usecases/crud/get_all_journal_entries_usecase.dart';
import 'package:scope/features/journal/domain/usecases/crud/get_journal_entry_by_id_usecase.dart';
import 'package:scope/features/journal/domain/usecases/crud/get_question_set_by_id_usecase.dart';
import 'package:scope/features/journal/domain/usecases/crud/undo_journal_entry_deletion_usecase.dart';
import 'package:scope/features/journal/domain/usecases/crud/update_journal_entry_usecase.dart';
import 'package:scope/features/journal/domain/usecases/crud/watch_global_question_sets_usecase.dart';

@injectable
class JournalEntryFacade {
  JournalEntryFacade(
    this.createJournalEntryUsecase,
    this.updateJournalEntryUsecase,
    this.deleteJournalEntryUsecase,
    this.getAllJournalEntriesUsecase,
    this.undoJournalEntryDeletionUsecase,
    this.analyzeJournalEntryStatsUseCase,
    this.watchGlobalQuestionSetsUsecase,
    this.getQuestionSetByIdUsecase,
    this.getJournalEntryByIdUsecase,
  );
  final CreateJournalEntryUsecase createJournalEntryUsecase;
  final UpdateJournalEntryUsecase updateJournalEntryUsecase;
  final DeleteJournalEntryUsecase deleteJournalEntryUsecase;
  final GetAllJournalEntriesUsecase getAllJournalEntriesUsecase;
  final UndoJournalEntryDeletionUsecase undoJournalEntryDeletionUsecase;
  final AnalyzeJournalEntryStatsUseCase analyzeJournalEntryStatsUseCase;
  final WatchGlobalQuestionSetsUsecase watchGlobalQuestionSetsUsecase;
  final GetQuestionSetByIdUsecase getQuestionSetByIdUsecase;
  final GetJournalEntryByIdUsecase getJournalEntryByIdUsecase;
}
