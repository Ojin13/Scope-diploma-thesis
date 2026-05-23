import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/journal/domain/usecases/dto/journal_entry_creation_dto.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/data/local/tables/journal/journal_entry_purpose.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/unit_of_work.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class CreateJournalEntryUsecase
    implements UseCase<String, JournalEntryCreationDto> {
  CreateJournalEntryUsecase(
    this.journalEntryRepository,
    this.timePeriodRepository,
    this._unitOfWork,
    this._analyticsService,
    this._userRepository,
    this._completionEventService,
    this._completeChecklistItemUseCase,
  );
  final JournalEntryRepository journalEntryRepository;
  final TimePeriodRepository timePeriodRepository;
  final UnitOfWork _unitOfWork;
  final AnalyticsService _analyticsService;
  final UserRepository _userRepository;
  final UserEventQueuer _completionEventService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;

  @override
  Future<Result<String>> call(JournalEntryCreationDto dto) async {
    LoggerService.logDebug(
      'CreateJournalEntryUsecase: creating entry '
      'timePeriod=${dto.timePeriodType.name} purpose=${dto.purpose.name} '
      'isGuided=${dto.guidedJournalQuestionSetId != null} '
      'linkedToGoal=${dto.goalId != null}',
    );
    try {
      final entryId = createUuid();

      final txResult = await _unitOfWork.transaction(() async {
        final timePeriodResult = await timePeriodRepository
            .handleTimePeriodInitialization(
              timePeriodType: dto.timePeriodType,
              timePeriodValue: dto.timePeriodValue.getStartOfDay(),
            );

        if (timePeriodResult is Failure) {
          throw Exception('Failed to init time period for journal entry');
        }

        final timePeriod = timePeriodResult.getValue()!;

        // one plan or retrospection per period per user
        if (dto.purpose != JournalEntryPurpose.normalWrite) {
          final existsResult = await journalEntryRepository.existsWithPurpose(
            timePeriodId: timePeriod.id,
            purpose: dto.purpose,
          );
          if (existsResult is Success<bool> && existsResult.value) {
            final purposeName = dto.purpose == JournalEntryPurpose.plan
                ? 'plan'
                : 'retrospection';
            throw Exception(
              'A $purposeName entry already exists for this time period',
            );
          }
        }

        final newEntry = JournalEntry(
          id: entryId,
          headline: dto.headline,
          content: dto.content,
          timePeriod: timePeriod,
          isDeleted: false,
          purpose: dto.purpose,
          guidedJournalQuestionSetId: dto.guidedJournalQuestionSetId,
          goalId: dto.goalId,
        );

        final createResult = await journalEntryRepository.create(newEntry);

        if (createResult is Failure) {
          throw Exception('Failed to create journal entry');
        }

        return createResult;
      });

      if (txResult is Success) {
        // deletions free up slots since we count from the current snapshot
        final dailyCount = await _getDailyJournalCount(dto.timePeriodValue);
        const limit = ExpCalculationService.maxDailyJournalEntriesForExp;
        final shouldGrantExp = dailyCount < limit;

        LoggerService.logDebug(
          'CreateJournalEntryUsecase: XP decision '
          'dailyCount=$dailyCount/$limit shouldGrantExp=$shouldGrantExp',
        );

        if (shouldGrantExp) {
          final journalExp = ExpCalculationService.calculateJournalEntryExp(
            dto.content.length,
          );
          await _userRepository.grantExp(journalExp);
          await _userRepository.grantSilver(1);

          LoggerService.logDebug(
            'CreateJournalEntryUsecase: granted rewards '
            'journalExp=$journalExp silverDelta=1',
          );

          await _completionEventService.queueGrantRewardEvent(
            goldAmount: 0,
            expAmount: journalExp,
            silverAmount: 1,
            reason: RewardReason.journalEntryCreation,
          );
        }

        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.journalEntryCreated(
              guidedPromptId: dto.guidedJournalQuestionSetId,
            ),
          ),
        );
      }

      // outside the transaction on purpose
      if (txResult is Success) {
        if (dto.guidedJournalQuestionSetId != null) {
          unawaited(
            _completeChecklistItemUseCase(
              ChecklistItemType.writeGuidedJournalEntry,
            ),
          );
        } else {
          unawaited(
            _completeChecklistItemUseCase(
              ChecklistItemType.writeUnguidedJournalEntry,
            ),
          );
        }
      }

      if (txResult is Failure) {
        return const Failure('Failed to create journal entry');
      }

      return Success(entryId);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create journal entry';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Future<int> _getDailyJournalCount(DateTime date) async {
    final snapshotResult = await journalEntryRepository.getSnapshot();
    final entries = switch (snapshotResult) {
      Success(:final value) => value,
      Failure() => <JournalEntry>[],
    };

    return entries.where((e) => e.timePeriod.timeValue.isSameDay(date)).length;
  }
}
