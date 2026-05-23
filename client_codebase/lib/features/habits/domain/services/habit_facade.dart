import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/usecases/complete_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/archive_published_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/check_habit_slot_limit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/create_habit_unit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/create_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/delete_habit_completion_log_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/delete_habit_unit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/delete_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/get_all_habits_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/prepare_cached_premade_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/publish_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/reset_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/undo_habit_completion_log_deletion_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/undo_habit_unit_deletion_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/unlink_premade_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_banner_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_completion_log_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_unit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/crud/update_habit_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_all_habit_units_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_current_streak_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_custom_premade_habits_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_habit_all_time_max_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_habit_period_statistics_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_habit_statistics_for_journal_suggestion_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_habits_for_day.dart';
import 'package:scope/features/habits/domain/usecases/get_premade_habits.dart';
import 'package:scope/features/habits/domain/usecases/get_projections_by_premade_habit_id_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_real_life_stats_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_total_habit_completions_usecase.dart';
import 'package:scope/features/habits/domain/usecases/update_published_habit_usecase.dart';

@injectable
class HabitFacade {
  HabitFacade(
    this.completeHabitUseCase,
    this.createHabitUseCase,
    this.createHabitUnitUseCase,
    this.getAllHabitsUseCase,
    this.getAllHabitUnitsUseCase,
    this.deleteHabitUseCase,
    this.deleteHabitUnitUseCase,
    this.deleteHabitCompletionLogUseCase,
    this.undoHabitCompletionLogDeletionUseCase,
    this.undoHabitUnitDeletionUseCase,
    this.updateHabitCompletionLogUseCase,
    this.updateHabitUnitUseCase,
    this.updateHabitUseCase,
    this.resetHabitUseCase,
    this.getHabitsForDay,
    this.getCurrentStreakUseCase,
    this.getHabitPeriodStatisticsUseCase,
    this.getHabitStatisticsForJournalSuggestionUsecase,
    this.getTotalHabitCompletionsUseCase,
    this.getRealLifeStatsUseCase,
    this.publishHabitUseCase,
    this.getCustomPremadeHabitsUseCase,
    this.getPremadeHabitsUseCase,
    this.getProjectionsByPremadeHabitIdUseCase,
    this.prepareCachedPremadeHabitUseCase,
    this.updatePublishedHabitUseCase,
    this.archivePublishedHabitUseCase,
    this.unlinkPremadeHabitUseCase,
    this.updateHabitBannerUseCase,
    this.checkHabitSlotLimitUseCase,
    this.getHabitAllTimeMaxUseCase,
  );
  final CheckHabitSlotLimitUseCase checkHabitSlotLimitUseCase;
  final CompleteHabitUseCase completeHabitUseCase;
  final CreateHabitUseCase createHabitUseCase;
  final CreateHabitUnitUseCase createHabitUnitUseCase;
  final GetAllHabitsUseCase getAllHabitsUseCase;
  final GetAllHabitUnitsUsecase getAllHabitUnitsUseCase;
  final DeleteHabitUseCase deleteHabitUseCase;
  final DeleteHabitUnitUseCase deleteHabitUnitUseCase;
  final DeleteHabitCompletionLogUseCase deleteHabitCompletionLogUseCase;
  final UndoHabitCompletionLogDeletionUseCase
  undoHabitCompletionLogDeletionUseCase;
  final UndoHabitUnitDeletionUseCase undoHabitUnitDeletionUseCase;
  final UpdateHabitCompletionLogUseCase updateHabitCompletionLogUseCase;
  final UpdateHabitUnitUseCase updateHabitUnitUseCase;
  final UpdateHabitUseCase updateHabitUseCase;
  final ResetHabitUseCase resetHabitUseCase;
  final GetHabitsForDay getHabitsForDay;
  final GetCurrentStreakUseCase getCurrentStreakUseCase;
  final GetHabitPeriodStatisticsUseCase getHabitPeriodStatisticsUseCase;
  final GetHabitStatisticsForJournalSuggestionUsecase
  getHabitStatisticsForJournalSuggestionUsecase;
  final GetTotalHabitCompletionsUseCase getTotalHabitCompletionsUseCase;
  final GetRealLifeStatsUseCase getRealLifeStatsUseCase;
  final PublishHabitUseCase publishHabitUseCase;
  final GetCustomPremadeHabitsUseCase getCustomPremadeHabitsUseCase;
  final GetPremadeHabitsUseCase getPremadeHabitsUseCase;
  final GetProjectionsByPremadeHabitIdUseCase
  getProjectionsByPremadeHabitIdUseCase;
  final PrepareCachedPremadeHabitUseCase prepareCachedPremadeHabitUseCase;
  final UpdatePublishedHabitUseCase updatePublishedHabitUseCase;
  final ArchivePublishedHabitUseCase archivePublishedHabitUseCase;
  final UnlinkPremadeHabitUseCase unlinkPremadeHabitUseCase;
  final UpdateHabitBannerUseCase updateHabitBannerUseCase;
  final GetHabitAllTimeMaxUseCase getHabitAllTimeMaxUseCase;
}
