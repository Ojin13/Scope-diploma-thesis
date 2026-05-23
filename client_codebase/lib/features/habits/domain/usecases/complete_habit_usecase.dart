import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/app/services/user_event_queuer.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/habits/domain/models/habit_completion_log.dart';
import 'package:scope/features/habits/domain/repository/habit_completion_log_repository.dart';
import 'package:scope/features/habits/domain/services/experience_service.dart';
import 'package:scope/features/habits/domain/services/habit_completion_cost_service.dart';
import 'package:scope/features/habits/domain/services/real_life_stats_calculation_service.dart';
import 'package:scope/features/habits/domain/services/streak_service.dart';
import 'package:scope/features/habits/domain/usecases/dto/habit_completion_log_dto.dart';
import 'package:scope/features/habits/domain/usecases/notification/cancel_habit_reminder_usecase.dart';
import 'package:scope/features/habits/domain/usecases/notification/reconcile_habit_notifications_usecase.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/profile/domain/services/exp_calculation_service.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/events/reward_reason.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class CompleteHabitUseCase implements UseCase<void, HabitCompletionLogDto> {
  CompleteHabitUseCase(
    this.habitCompletionLogRepository,
    this.journalEntryRepository,
    this.userRepository,
    this._analyticsService,
    this._completionEventService,
    this._cancelHabitReminderUseCase,
    this._reconcileHabitNotificationsUseCase,
    this._completeChecklistItemUseCase,
  );
  final HabitCompletionLogRepository habitCompletionLogRepository;
  final JournalEntryRepository journalEntryRepository;
  final UserRepository userRepository;
  final AnalyticsService _analyticsService;
  final UserEventQueuer _completionEventService;
  final CancelHabitReminderUseCase _cancelHabitReminderUseCase;
  final ReconcileHabitNotificationsUseCase _reconcileHabitNotificationsUseCase;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;

  @override
  Future<Result<void>> call(HabitCompletionLogDto dto) async {
    LoggerService.logDebug(
      'CompleteHabitUseCase: logging completion habit=${dto.habit.id} '
      'isBadHabit=${dto.habit.isBadHabit} category=${dto.habit.categoryType.name} '
      'logTime=${dto.logTime.toIso8601String()}',
    );
    try {
      // Calculate cost if logging in the past. Cost scales with avatar level,
      // so we need the current user before computing it.
      final userResult = await userRepository.getCurrentUser();
      final currentUser = switch (userResult) {
        Success(:final value) => value,
        Failure() => null,
      };
      final avatarLevel = currentUser == null
          ? 1
          : AvatarStatsService.calculateLevel(currentUser);
      final cost = HabitCompletionCostService.calculateCost(
        dto.logTime,
        avatarLevel,
      );

      if (cost > 0) {
        final currentGold = currentUser?.goldAmount ?? 0;
        if (currentGold < cost) {
          return Failure(
            'Insufficient gold. You need $cost gold to log this completion in the past.',
          );
        }

        // Deduct gold
        final deductResult = await userRepository.grantGold(-cost);
        if (deductResult is Failure) {
          const msg = 'Failed to deduct gold for past log';
          LoggerService.logError(msg);
          return const Failure(msg);
        }

        // Log analytics event for gold spent
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.goldSpent(
              amount: cost,
              purpose: EventGoldPurpose.pastHabitLog,
            ),
          ),
        );
      }

      // Check if user already received experience for this habit on the log date.
      // Used to cap both habit-level XP and user avatar XP to once per habit per day.
      final alreadyGotExpForHabit = dto.habit.completionLogs
          .where(
            (log) =>
                log.logTime.isSameDay(dto.logTime) && log.gainedExperience > 0,
          )
          .isNotEmpty;

      // Check daily cap: count XP-earning completions across ALL habits for this day.
      // Deletions free up slots since we count from the current snapshot.
      final allLogs = await _getAllCompletionLogs();
      final dailyExpCompletionCount = allLogs
          .where(
            (log) =>
                log.logTime.isSameDay(dto.logTime) && log.gainedExperience > 0,
          )
          .length;
      final dailyCapReached =
          dailyExpCompletionCount >=
          ExpCalculationService.maxDailyHabitCompletionsForExp;

      // XP is blocked if either the per-habit dedup or the daily cap applies.
      final shouldSkipExp = alreadyGotExpForHabit || dailyCapReached;

      LoggerService.logDebug(
        'CompleteHabitUseCase: XP decision habit=${dto.habit.id} '
        'alreadyGotExpForHabit=$alreadyGotExpForHabit '
        'dailyExpCount=$dailyExpCompletionCount/'
        '${ExpCalculationService.maxDailyHabitCompletionsForExp} '
        'dailyCapReached=$dailyCapReached shouldSkipExp=$shouldSkipExp',
      );

      final statGains = await _calculateGainedStats(dto);

      final logResult = await habitCompletionLogRepository.logHabitCompletion(
        habit: dto.habit,
        habitUnit: dto.habitUnit,
        quantity: dto.quantity,
        timestamp: dto.logTime,
        gainedExperience: await _calculateGainedExperience(
          dto,
          shouldSkipExp: shouldSkipExp,
        ),
        gainedStrength: statGains.strength,
        gainedIntelligence: statGains.intelligence,
        gainedSocial: statGains.social,
        gainedVitality: statGains.vitality,
        gainedClarity: statGains.clarity,
        gainedCharisma: statGains.charisma,
        gainedWillpower: statGains.willpower,
        note: dto.note,
        // `cost` is the use-case's own computation (line 64) - the same
        // value that was deducted from the user's gold. Previously we
        // stored `dto.logPrice` (UI-supplied) which could drift from the
        // actually-deducted amount if the avatar level changed between
        // panel-open and submit.
        logPrice: cost,
      );

      // If logging in the past and log was created successfully, queue reward event
      if (cost > 0 && logResult is Success) {
        await _completionEventService.queueGrantRewardEvent(
          goldAmount: -cost,
          expAmount: 0,
          reason: RewardReason.pastHabitCompletion,
        );
      }

      // Log analytics events for habit completion
      if (logResult is Success) {
        final streakService = StreakService();
        final streakResult = streakService.getCurrentStreak(dto.habit);
        final streakDays = switch (streakResult) {
          Success(:final value) => value,
          Failure() => 0,
        };

        final isPast = cost > 0;

        // Log habit completion event
        unawaited(
          _analyticsService.logEvent(
            AnalyticsEvent.habitCompletionLogged(
              streakDays: streakDays,
              isPast: isPast,
              habitCategory: dto.habit.categoryType,
              isBadHabit: dto.habit.isBadHabit,
            ),
          ),
        );

        // Log streak milestone events (7, 30, 100 days)
        if (streakDays == 7 || streakDays == 30 || streakDays == 100) {
          unawaited(
            _analyticsService.logEvent(
              AnalyticsEvent.habitStreakAchieved(
                streakDays: streakDays,
              ),
            ),
          );
        }
      }

      // Grant user avatar XP and silver.
      // - Good habits: grant XP + silver reward, gated by per-habit dedup and daily cap.
      // - Bad habits: never grant XP, always deduct silver as a penalty.
      if (logResult is Success) {
        final isBadHabit = dto.habit.isBadHabit;
        final expDelta = (!shouldSkipExp && !isBadHabit)
            ? ExpCalculationService.habitLogExp
            : 0;
        final int silverDelta;
        if (isBadHabit) {
          silverDelta = -1;
        } else if (!shouldSkipExp) {
          silverDelta = 1;
        } else {
          silverDelta = 0;
        }

        LoggerService.logDebug(
          'CompleteHabitUseCase: granting rewards habit=${dto.habit.id} '
          'isBadHabit=$isBadHabit shouldSkipExp=$shouldSkipExp '
          'expDelta=$expDelta silverDelta=$silverDelta',
        );

        if (expDelta != 0 || silverDelta != 0) {
          if (expDelta != 0) {
            await userRepository.grantExp(expDelta);
          }
          if (silverDelta != 0) {
            await userRepository.grantSilver(silverDelta);
          }

          await _completionEventService.queueGrantRewardEvent(
            goldAmount: 0,
            expAmount: expDelta,
            silverAmount: silverDelta,
            reason: RewardReason.habitCompletion,
          );
        }

        if (isBadHabit) {
          unawaited(
            _completeChecklistItemUseCase(ChecklistItemType.getBadHabit),
          );
        }

        if (!shouldSkipExp && !isBadHabit) {
          // Check if all daily habits are now completed → cancel reminder
          unawaited(_cancelHabitReminderUseCase());

          // Reconcile per-habit notifications (completed habit will be excluded)
          unawaited(_reconcileHabitNotificationsUseCase());
        }
      }

      return logResult;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to log habit completion';
      LoggerService.logErrorToCrashlytics(
        message: msg,
        error: e,
        stackTrace: stackTrace,
      );
      return const Failure(msg);
    }
  }

  Future<int> _calculateGainedExperience(
    HabitCompletionLogDto dto, {
    required bool shouldSkipExp,
  }) async {
    final streakService = StreakService();

    final consecutiveDaysWithLogs = streakService
        .getNumberOfConsecutiveShowDaysWithLogs(dto.habit, dto.logTime);

    switch (consecutiveDaysWithLogs) {
      case Success(:final value):
        {
          final gainedExperience =
              ExperienceService.calculateExperienceForHabitCompletion(
                consecutiveDaysWithLogs: value,
                alreadyGotExpToday: shouldSkipExp,
                grantBonus:
                    dto.logTime.isSameDay(MockableDate.localNow()) ||
                    dto.logTime.isAfterOrSame(MockableDate.localNow()),
              );

          return gainedExperience;
        }
      case Failure():
        {
          return 0;
        }
    }
  }

  Future<_StatGains> _calculateGainedStats(HabitCompletionLogDto dto) async {
    // Check if user already made any completion logs for this habit today.
    // If so, we won't grant stats again for today (same as experience).
    final alreadyGotStatsToday = dto.habit.completionLogs
        .where((log) => log.logTime.isSameDay(dto.logTime) && !log.isDeleted)
        .isNotEmpty;

    if (alreadyGotStatsToday) {
      return _StatGains(
        strength: null,
        intelligence: null,
        social: null,
        vitality: null,
        clarity: null,
        charisma: null,
        willpower: null,
      );
    }

    // Get uncapped stat values from the habit
    final uncappedStrength = dto.habit.statStrength;
    final uncappedIntelligence = dto.habit.statIntelligence;
    final uncappedSocial = dto.habit.statSocial;
    final uncappedVitality = dto.habit.statVitality;
    final uncappedClarity = dto.habit.statClarity;
    final uncappedCharisma = dto.habit.statCharisma;
    final uncappedWillpower = dto.habit.statWillpower;

    // If this is a bad habit, don't apply daily cap (user can lose unlimited stats)
    if (dto.habit.isBadHabit) {
      return _StatGains(
        strength: uncappedStrength,
        intelligence: uncappedIntelligence,
        social: uncappedSocial,
        vitality: uncappedVitality,
        clarity: uncappedClarity,
        charisma: uncappedCharisma,
        willpower: uncappedWillpower,
      );
    }

    // For good habits, apply daily cap.
    // Daily net change intentionally includes both:
    // - stats already granted by other habit completions for that day
    // - stats granted by journal entries for that day
    //
    // Journal entries themselves are not capped by maxDailyStatGain, but their
    // stored gains still consume the remaining capacity for habit grants.
    // This keeps habit gains bounded while still honoring journal-based gains.
    // Get all completion logs and journal AI deltas to calculate daily net changes.
    final allCompletionLogs = await _getAllCompletionLogs();
    final allJournalEntries = await _getAllJournalEntries();

    final dailyNetChanges =
        RealLifeStatsCalculationService.calculateDailyNetChanges(
          targetDate: dto.logTime,
          allCompletionLogs: allCompletionLogs,
          allJournalEntries: allJournalEntries,
        );

    // Apply cap to each positive stat gain
    final cappedStrength = uncappedStrength != null
        ? RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: uncappedStrength,
            currentNetChange: dailyNetChanges[RealLifeStatType.strength] ?? 0,
          )
        : null;

    final cappedIntelligence = uncappedIntelligence != null
        ? RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: uncappedIntelligence,
            currentNetChange:
                dailyNetChanges[RealLifeStatType.intelligence] ?? 0,
          )
        : null;

    final cappedSocial = uncappedSocial != null
        ? RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: uncappedSocial,
            currentNetChange: dailyNetChanges[RealLifeStatType.social] ?? 0,
          )
        : null;

    final cappedVitality = uncappedVitality != null
        ? RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: uncappedVitality,
            currentNetChange: dailyNetChanges[RealLifeStatType.vitality] ?? 0,
          )
        : null;

    final cappedClarity = uncappedClarity != null
        ? RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: uncappedClarity,
            currentNetChange: dailyNetChanges[RealLifeStatType.clarity] ?? 0,
          )
        : null;

    final cappedCharisma = uncappedCharisma != null
        ? RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: uncappedCharisma,
            currentNetChange: dailyNetChanges[RealLifeStatType.charisma] ?? 0,
          )
        : null;

    final cappedWillpower = uncappedWillpower != null
        ? RealLifeStatsCalculationService.calculateCappedGain(
            requestedGain: uncappedWillpower,
            currentNetChange: dailyNetChanges[RealLifeStatType.willpower] ?? 0,
          )
        : null;

    return _StatGains(
      strength: cappedStrength,
      intelligence: cappedIntelligence,
      social: cappedSocial,
      vitality: cappedVitality,
      clarity: cappedClarity,
      charisma: cappedCharisma,
      willpower: cappedWillpower,
    );
  }

  Future<List<HabitCompletionLog>> _getAllCompletionLogs() async {
    final logsResult = await habitCompletionLogRepository.getSnapshot();

    switch (logsResult) {
      case Success(:final value):
        return value;
      case Failure(:final message):
        LoggerService.logError(
          'Failed to get completion logs for daily cap calculation',
          message,
        );
        return [];
    }
  }

  Future<List<JournalEntry>> _getAllJournalEntries() async {
    final journalStreamResult = journalEntryRepository.getHydratedStream();

    switch (journalStreamResult) {
      case Success(:final value):
        return value.first;
      case Failure(:final message):
        LoggerService.logError(
          'Failed to get journal entries for daily cap calculation',
          message,
        );
        return [];
    }
  }
}

class _StatGains {
  _StatGains({
    required this.strength,
    required this.intelligence,
    required this.social,
    required this.vitality,
    required this.clarity,
    required this.charisma,
    required this.willpower,
  });
  final int? strength;
  final int? intelligence;
  final int? social;
  final int? vitality;
  final int? clarity;
  final int? charisma;
  final int? willpower;
}
