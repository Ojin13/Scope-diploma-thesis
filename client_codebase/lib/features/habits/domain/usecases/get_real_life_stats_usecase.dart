import 'package:collection/collection.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/habits/domain/services/real_life_stats_calculation_service.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class GetRealLifeStatsUseCase
    implements UseCase<Stream<RealLifeStats>, NoParams> {
  GetRealLifeStatsUseCase(
    this.authRepository,
    this.userRepository,
    this.habitRepository,
    this.journalEntryRepository,
    this.dayChangeService,
  );
  final AuthRepository authRepository;
  final UserRepository userRepository;
  final HabitRepository habitRepository;
  final JournalEntryRepository journalEntryRepository;
  final DayChangeService dayChangeService;

  @override
  Future<Result<Stream<RealLifeStats>>> call(NoParams params) async {
    try {
      // 1. Get current user stream by combining auth state with users stream
      final authStream = authRepository.authStateChanges;
      final allUsersStream = userRepository.getStream().getOrDefault(
        Stream.value(<AppUser>[]),
      );

      final userStream =
          CombineLatestStream.combine2<String?, List<AppUser>, AppUser?>(
            authStream,
            allUsersStream,
            (String? currentUserId, List<AppUser> allUsers) {
              if (currentUserId == null) {
                return null;
              }

              return allUsers.firstWhereOrNull(
                (user) => user.id == currentUserId,
              );
            },
          );

      // 2. Get habit stream
      final habitsStreamResult = habitRepository.getHydratedStream();
      if (habitsStreamResult case Failure(:final message)) {
        return Failure('Failed to get habits stream: $message');
      }

      // 3. Get hydrated journal entry stream
      final journalEntriesStreamResult = journalEntryRepository
          .getHydratedStream();
      if (journalEntriesStreamResult case Failure(:final message)) {
        return Failure('Failed to get journal entries stream: $message');
      }

      final habitsStream = habitsStreamResult.getValue()!;
      final journalEntriesStream = journalEntriesStreamResult.getValue()!;

      // 4. Get day change stream
      final dayChangeStream = dayChangeService.dayChangeStream;

      // 5. Combine user, habits, journals, and day change streams
      final statsStream =
          CombineLatestStream.combine4<
            AppUser?,
            List<Habit>,
            List<JournalEntry>,
            DateTime,
            RealLifeStats
          >(userStream, habitsStream, journalEntriesStream, dayChangeStream, (
            AppUser? user,
            List<Habit> habits,
            List<JournalEntry> journalEntries,
            DateTime currentDay,
          ) {
            // If no user, return empty stats
            if (user == null) {
              return RealLifeStats.empty();
            }

            // Extract all completion logs from all habits
            final allCompletionLogs = <HabitCompletionLog>[];
            for (final habit in habits) {
              allCompletionLogs.addAll(habit.completionLogs);
            }

            // Calculate stats using habits + journal AI deltas
            final realLifeStats =
                RealLifeStatsCalculationService.calculateRealLifeStats(
                  registrationDate: user.createdAt,
                  currentDate: MockableDate.localNow(),
                  allCompletionLogs: allCompletionLogs,
                  allJournalEntries: journalEntries,
                );

            return realLifeStats;
          });

      return Success(statsStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create real-life stats stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
