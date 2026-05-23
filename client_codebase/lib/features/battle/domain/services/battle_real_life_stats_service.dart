import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/services/real_life_stats_calculation_service.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class BattleRealLifeStatsService {
  BattleRealLifeStatsService(
    this._habitRepository,
    this._journalEntryRepository,
  );

  final HabitRepository _habitRepository;
  final JournalEntryRepository _journalEntryRepository;

  Future<RealLifeStats?> computeFromRepositories({
    required DateTime registrationDate,
  }) async {
    return RealLifeStatsCalculationService.computeFromRepositories(
      registrationDate: registrationDate,
      habitRepository: _habitRepository,
      journalEntryRepository: _journalEntryRepository,
    );
  }

  RealLifeStats computeFromCompletionLogs({
    required DateTime registrationDate,
    required List<HabitCompletionLog> completionLogs,
  }) {
    return RealLifeStatsCalculationService.calculateRealLifeStats(
      registrationDate: registrationDate,
      currentDate: MockableDate.localNow(),
      allCompletionLogs: completionLogs,
    );
  }
}
