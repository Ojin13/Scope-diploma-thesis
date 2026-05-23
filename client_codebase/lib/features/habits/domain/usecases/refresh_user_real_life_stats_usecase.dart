import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/events/real_life_stats_updated_event_payload.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/models/user_event.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/repository/queue_event_repository.dart';
import 'package:scope/features/habits/domain/services/real_life_stats_calculation_service.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope_core/layers/data/local/tables/events/event_type.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

// runs as a pre-sync hook, failures are logged but do not block sync
@injectable
class RefreshUserRealLifeStatsUseCase {
  RefreshUserRealLifeStatsUseCase(
    this._authRepository,
    this._userRepository,
    this._habitRepository,
    this._journalEntryRepository,
    this._userEventRepository,
  );

  final AuthRepository _authRepository;
  final UserRepository _userRepository;
  final HabitRepository _habitRepository;
  final JournalEntryRepository _journalEntryRepository;
  final UserEventRepository _userEventRepository;

  Future<void> call() async {
    try {
      if (_authRepository.isCurrentUserAnonymous()) {
        return;
      }

      final currentUserId = _authRepository.getCurrentUserIdOrThrow();

      final userResult = await _userRepository.getById(currentUserId);
      final user = userResult.getValue();
      if (user == null) {
        return;
      }

      final habitsStreamResult = _habitRepository.getHydratedStream();
      final habitsStream = habitsStreamResult.getValue();
      if (habitsStream == null) {
        return;
      }
      final habits = await habitsStream.first;

      final allCompletionLogs = <HabitCompletionLog>[];
      for (final habit in habits) {
        allCompletionLogs.addAll(habit.completionLogs);
      }

      final journalStreamResult = _journalEntryRepository.getHydratedStream();
      final journalStream = journalStreamResult.getValue();
      final journalEntries = journalStream != null
          ? await journalStream.first
          : const <JournalEntry>[];

      final stats = RealLifeStatsCalculationService.calculateRealLifeStats(
        registrationDate: user.createdAt,
        currentDate: MockableDate.localNow(),
        allCompletionLogs: allCompletionLogs,
        allJournalEntries: journalEntries,
      );

      if (user.realLifeStrength == stats.strength &&
          user.realLifeIntelligence == stats.intelligence &&
          user.realLifeSocial == stats.social &&
          user.realLifeVitality == stats.vitality &&
          user.realLifeClarity == stats.clarity &&
          user.realLifeCharisma == stats.charisma &&
          user.realLifeWillpower == stats.willpower) {
        return;
      }

      final updatedUser = user.copyWith(
        realLifeStrength: stats.strength,
        realLifeIntelligence: stats.intelligence,
        realLifeSocial: stats.social,
        realLifeVitality: stats.vitality,
        realLifeClarity: stats.clarity,
        realLifeCharisma: stats.charisma,
        realLifeWillpower: stats.willpower,
      );

      await _userRepository.update(updatedUser);

      await _userEventRepository.create(
        UserEvent(
          id: createUuid(),
          eventType: UserEventType.realLifeStatsUpdated,
          eventData: jsonEncode(
            RealLifeStatsUpdatedEventPayload(
              realLifeStrength: stats.strength,
              realLifeIntelligence: stats.intelligence,
              realLifeSocial: stats.social,
              realLifeVitality: stats.vitality,
              realLifeClarity: stats.clarity,
              realLifeCharisma: stats.charisma,
              realLifeWillpower: stats.willpower,
            ).toJson(),
          ),
          isDeleted: false,
        ),
      );

      LoggerService.logDebug(
        'Refreshed real-life stats: '
        'STR=${stats.strength} INT=${stats.intelligence} '
        'SOC=${stats.social} VIT=${stats.vitality} CLR=${stats.clarity} '
        'CHA=${stats.charisma} WIL=${stats.willpower}',
      );
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to refresh real-life stats (non-critical)',
        e,
        stackTrace,
      );
    }
  }
}
