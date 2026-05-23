import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/features/achievements/domain/checkers/achievement_checker.dart';
import 'package:scope/features/achievements/domain/models/achievement_definition.dart';
import 'package:scope/features/achievements/domain/services/achievement_check_service.dart';
import 'package:scope/features/achievements/domain/services/achievement_facade.dart';
import 'package:scope/features/achievements/presentation/widgets/achievement_unlock_dialog.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/usecases/crud/get_all_adventure_quests_usecase.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/arena/domain/usecases/get_all_arena_fights_usecase.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/usecases/crud/get_all_dungeon_fights_usecase.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/usecases/crud/get_all_goals_usecase.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/usecases/crud/get_all_habits_usecase.dart';
import 'package:scope/features/habits/domain/usecases/get_real_life_stats_usecase.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/usecases/crud/get_equipped_loadout_usecase.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/usecases/crud/get_all_journal_entries_usecase.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/usecases/crud/get_all_projects_usecase.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/usecases/crud/get_all_soldiers_usecase.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/usecases/crud/get_all_tasks_usecase.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stats.dart';
import 'package:scope_core/scope_core.dart';

part 'achievement_bloc.freezed.dart';
part 'achievement_bloc_event.dart';
part 'achievement_bloc_state.dart';

@singleton
class AchievementBloc extends Bloc<AchievementBlocEvent, AchievementBlocState> {
  AchievementBloc({
    required AchievementFacade achievementFacade,
    required AchievementCheckService achievementCheckService,
    required GetRealLifeStatsUseCase getRealLifeStatsUseCase,
    required GetAllHabitsUseCase getAllHabitsUseCase,
    required GetAllGoalsUsecase getAllGoalsUseCase,
    required GetAllJournalEntriesUsecase getAllJournalEntriesUseCase,
    required GetAllSoldiersUseCase getAllSoldiersUseCase,
    required GetEquippedLoadoutUseCase getEquippedLoadoutUseCase,
    required GetAllTasksUsecase getAllTasksUseCase,
    required GetAllProjectsUsecase getAllProjectsUseCase,
    required GetAllDungeonFightsUseCase getAllDungeonFightsUseCase,
    required GetAllArenaFightsUseCase getAllArenaFightsUseCase,
    required GetAllAdventureQuestsUseCase getAllAdventureQuestsUseCase,
  }) : _achievementFacade = achievementFacade,
       _achievementCheckService = achievementCheckService,
       _getRealLifeStatsUseCase = getRealLifeStatsUseCase,
       _getAllHabitsUseCase = getAllHabitsUseCase,
       _getAllGoalsUseCase = getAllGoalsUseCase,
       _getAllJournalEntriesUseCase = getAllJournalEntriesUseCase,
       _getAllSoldiersUseCase = getAllSoldiersUseCase,
       _getEquippedLoadoutUseCase = getEquippedLoadoutUseCase,
       _getAllTasksUseCase = getAllTasksUseCase,
       _getAllProjectsUseCase = getAllProjectsUseCase,
       _getAllDungeonFightsUseCase = getAllDungeonFightsUseCase,
       _getAllArenaFightsUseCase = getAllArenaFightsUseCase,
       _getAllAdventureQuestsUseCase = getAllAdventureQuestsUseCase,
       super(const AchievementBlocState()) {
    on<AchievementBlocEvent>(_onEvent);

    add(const AchievementBlocEvent.watchDefinitions());
    add(const AchievementBlocEvent.watchRealLifeStats());
    add(const AchievementBlocEvent.watchHabits());
    add(const AchievementBlocEvent.watchGoals());
    add(const AchievementBlocEvent.watchJournal());
    add(const AchievementBlocEvent.watchSoldiers());
    add(const AchievementBlocEvent.watchEquipment());
    add(const AchievementBlocEvent.watchTasks());
    add(const AchievementBlocEvent.watchProjects());
    add(const AchievementBlocEvent.watchDungeonFights());
    add(const AchievementBlocEvent.watchArenaFights());
    add(const AchievementBlocEvent.watchQuests());
  }

  final AchievementFacade _achievementFacade;
  final AchievementCheckService _achievementCheckService;
  final GetRealLifeStatsUseCase _getRealLifeStatsUseCase;
  final GetAllHabitsUseCase _getAllHabitsUseCase;
  final GetAllGoalsUsecase _getAllGoalsUseCase;
  final GetAllJournalEntriesUsecase _getAllJournalEntriesUseCase;
  final GetAllSoldiersUseCase _getAllSoldiersUseCase;
  final GetEquippedLoadoutUseCase _getEquippedLoadoutUseCase;
  final GetAllTasksUsecase _getAllTasksUseCase;
  final GetAllProjectsUsecase _getAllProjectsUseCase;
  final GetAllDungeonFightsUseCase _getAllDungeonFightsUseCase;
  final GetAllArenaFightsUseCase _getAllArenaFightsUseCase;
  final GetAllAdventureQuestsUseCase _getAllAdventureQuestsUseCase;

  Future<void> _onEvent(
    AchievementBlocEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    await event.map(
      watchDefinitions: (e) => _onWatchDefinitions(e, emit),
      watchRealLifeStats: (e) => _onWatchRealLifeStats(e, emit),
      watchHabits: (e) => _onWatchHabits(e, emit),
      watchGoals: (e) => _onWatchGoals(e, emit),
      watchJournal: (e) => _onWatchJournal(e, emit),
      watchSoldiers: (e) => _onWatchSoldiers(e, emit),
      watchEquipment: (e) => _onWatchEquipment(e, emit),
      watchTasks: (e) => _onWatchTasks(e, emit),
      watchProjects: (e) => _onWatchProjects(e, emit),
      watchDungeonFights: (e) => _onWatchDungeonFights(e, emit),
      watchArenaFights: (e) => _onWatchArenaFights(e, emit),
      watchQuests: (e) => _onWatchQuests(e, emit),
      fetchUnlockPercentages: (e) => _onFetchUnlockPercentages(e, emit),
    );
  }

  Future<void> _onWatchDefinitions(
    _WatchDefinitionsEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _achievementFacade.getAllDefinitionsUseCase(
      NoParams(),
    );
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<AchievementDefinition> definitions) {
            return state.copyWith(
              definitions: definitions,
              status: AchievementBlocStatus.loaded,
            );
          },
        );
      case Failure():
        emit(state.copyWith(status: AchievementBlocStatus.error));
    }
  }

  Future<void> _onWatchRealLifeStats(
    _WatchRealLifeStatsEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getRealLifeStatsUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (RealLifeStats stats) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.statsChanged(stats),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchHabits(
    _WatchHabitsEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllHabitsUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<Habit> habits) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.habitDataChanged(habits),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchGoals(
    _WatchGoalsEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllGoalsUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<Goal> goals) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.goalDataChanged(goals),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchJournal(
    _WatchJournalEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllJournalEntriesUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<JournalEntry> entries) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.journalDataChanged(entries),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchSoldiers(
    _WatchSoldiersEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllSoldiersUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<Soldier> soldiers) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.soldierDataChanged(soldiers),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchEquipment(
    _WatchEquipmentEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getEquippedLoadoutUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<EquippedItem> equippedItems) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.equipmentDataChanged(equippedItems),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchTasks(
    _WatchTasksEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllTasksUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<Task> tasks) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.taskDataChanged(tasks),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchProjects(
    _WatchProjectsEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllProjectsUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<Project> projects) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.projectDataChanged(projects),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchDungeonFights(
    _WatchDungeonFightsEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllDungeonFightsUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<DungeonFight> fights) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.dungeonFightDataChanged(fights),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchArenaFights(
    _WatchArenaFightsEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllArenaFightsUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<ArenaFight> fights) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.arenaFightDataChanged(fights),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _onWatchQuests(
    _WatchQuestsEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _getAllAdventureQuestsUseCase(NoParams());
    switch (result) {
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (List<AdventureQuest> quests) {
            unawaited(
              _checkAchievements(
                AchievementTrigger.questDataChanged(quests),
              ),
            );
            return state;
          },
        );
      case Failure():
        break;
    }
  }

  Future<void> _checkAchievements(AchievementTrigger trigger) async {
    final unlockedDefinitions = await _achievementCheckService
        .checkAchievements(trigger);

    for (final definition in unlockedDefinitions) {
      unawaited(
        ModalService.showModal(
          modal: AchievementUnlockDialog(definition: definition),
        ),
      );
    }
  }

  Future<void> _onFetchUnlockPercentages(
    _FetchUnlockPercentagesEvent event,
    Emitter<AchievementBlocState> emit,
  ) async {
    final result = await _achievementFacade.getUnlockPercentagesUseCase(
      NoParams(),
    );
    switch (result) {
      case Success(:final value):
        emit(state.copyWith(unlockPercentages: value));
      case Failure():
        break;
    }
  }
}
