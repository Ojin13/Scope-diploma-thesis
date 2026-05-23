import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart';
import 'package:scope/features/goals/data/data_source_factories/goal_source_factory.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/goal_guided_journal_status.dart';
import 'package:scope/features/goals/domain/models/goal_habit_connection.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope/features/goals/domain/models/task_goal_connection.dart';
import 'package:scope/features/goals/domain/repository/goal_habit_connector_repository.dart';
import 'package:scope/features/goals/domain/repository/goal_repository.dart';
import 'package:scope/features/goals/domain/repository/infocard_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_guided_journal_repository.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/repository/habit_repository.dart';
import 'package:scope/features/journal/domain/models/journal_entry.dart';
import 'package:scope/features/journal/domain/repository/journal_entry_repository.dart';
import 'package:scope/features/monsters/domain/models/premade_dungeon.dart';
import 'package:scope/features/monsters/domain/repository/premade_dungeon_repository.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/goal_dao.dart';
import 'package:scope_core/layers/data/local/seeder/default_db_data.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

typedef _AuxHydrationData = (
  Map<String, List<PremadeGoalGuidedJournal>>,
  List<JournalEntry>,
  Set<String>,
  Map<String, String>,
);

@LazySingleton(as: GoalRepository)
class GoalRepositoryImpl extends MultiSourceRepository<Goal, GoalsTableData>
    implements GoalRepository {
  GoalRepositoryImpl(
    this._goalDao,
    this._timePeriodRepo,
    this._taskRepo,
    this._taskConnectorRepo,
    this._infocardRepo,
    this._habitRepo,
    this._habitConnectorRepo,
    this._premadeGuidedJournalRepo,
    this._journalEntryRepo,
    this._dungeonFightRepo,
    this._premadeDungeonRepo,
  ) : super(localDbDataSource: GoalSourceFactory.createSource(_goalDao));
  final GoalDao _goalDao;
  final TimePeriodRepository _timePeriodRepo;
  final TaskRepository _taskRepo;
  final TaskGoalConnectorRepository _taskConnectorRepo;
  final InfocardRepository _infocardRepo;
  final HabitRepository _habitRepo;
  final GoalHabitConnectorRepository _habitConnectorRepo;
  final PremadeGoalGuidedJournalRepository _premadeGuidedJournalRepo;
  final JournalEntryRepository _journalEntryRepo;
  final DungeonFightRepository _dungeonFightRepo;
  final PremadeDungeonRepository _premadeDungeonRepo;

  @override
  Result<Stream<List<Goal>>> getHydratedStream() {
    try {
      final goalStream = getStream().getValue();
      final timePeriodStream = _timePeriodRepo.getStream().getValue();
      final taskStream = _taskRepo.getStream().getValue();
      final taskConnectorStream = _taskConnectorRepo.getStream().getValue();
      final infocardStream = _infocardRepo.getStream().getValue();
      final habitStream = _habitRepo.getStream().getValue();
      final habitConnectorStream = _habitConnectorRepo.getStream().getValue();
      final journalEntryStream = _journalEntryRepo.getStream().getValue();
      final dungeonFightStream = _dungeonFightRepo.getStream().getValue();
      final premadeDungeonStream = _premadeDungeonRepo.getStream().getValue();

      final guidedJournalResult = _premadeGuidedJournalRepo
          .getHydratedStreamByGoalId();
      final guidedJournalStream = guidedJournalResult is Success
          ? guidedJournalResult.getValue()
          : null;

      if ([
        goalStream,
        timePeriodStream,
        taskStream,
        taskConnectorStream,
        infocardStream,
        habitStream,
        habitConnectorStream,
        guidedJournalStream,
        journalEntryStream,
        dungeonFightStream,
        premadeDungeonStream,
      ].any((stream) => stream == null)) {
        return const Failure(
          'Failed to fetch all necessary streams for goal hydration',
        );
      }

      // combine9 is the max, so pre-combine aux streams into one record
      final auxDataStream = CombineLatestStream.combine4(
        guidedJournalStream!,
        journalEntryStream!,
        dungeonFightStream!,
        premadeDungeonStream!,
        (
          Map<String, List<PremadeGoalGuidedJournal>> guidedJournals,
          List<JournalEntry> entries,
          List<DungeonFight> fights,
          List<PremadeDungeon> premadeDungeons,
        ) {
          final clearedDungeonIds = <String>{
            for (final f in fights)
              if (f.isVictory && !f.isDeleted) f.dungeonId,
          };
          final dungeonNamesById = <String, String>{
            for (final d in premadeDungeons)
              if (!d.isDeleted) d.id: d.name,
          };
          return (
            guidedJournals,
            entries,
            clearedDungeonIds,
            dungeonNamesById,
          );
        },
      );

      final hydratedStream =
          CombineLatestStream.combine8<
            List<Goal>,
            List<TimePeriod>,
            List<Task>,
            List<TaskGoalConnection>,
            List<Infocard>,
            List<Habit>,
            List<GoalHabitConnection>,
            _AuxHydrationData,
            List<Goal>
          >(
            goalStream!,
            timePeriodStream!,
            taskStream!,
            taskConnectorStream!,
            infocardStream!,
            habitStream!,
            habitConnectorStream!,
            auxDataStream,
            _hydrateGoals,
          );

      return Success(hydratedStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch hydrated stream of goals';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  List<Goal> _hydrateGoals(
    List<Goal> goals,
    List<TimePeriod> timePeriods,
    List<Task> tasks,
    List<TaskGoalConnection> taskConnectors,
    List<Infocard> infocards,
    List<Habit> habits,
    List<GoalHabitConnection> habitConnectors,
    _AuxHydrationData auxData,
  ) {
    final (
      guidedJournalsByPremadeGoalId,
      journalEntries,
      clearedDungeonIds,
      dungeonNamesById,
    ) = auxData;
    final timePeriodMap = <String, TimePeriod>{};
    for (final t in timePeriods) {
      timePeriodMap[t.id] = t;
    }

    final taskToGoalMap = <String, String>{};
    for (final c in taskConnectors) {
      taskToGoalMap[c.taskId] = c.goalId;
    }

    final taskMap = <String, Task>{};
    for (final t in tasks) {
      var hydratedTask = t;

      final taskTimePeriod = timePeriodMap[t.timePeriod.id];
      if (taskTimePeriod != null) {
        hydratedTask = hydratedTask.copyWith(timePeriod: taskTimePeriod);
      }

      final linkedGoalId = taskToGoalMap[t.id];
      if (linkedGoalId != null) {
        hydratedTask = hydratedTask.copyWith(
          linkedGoal: Goal.empty(linkedGoalId),
        );
      }

      taskMap[t.id] = hydratedTask;
    }

    // build subtask trees so the tree widget can render children
    for (final t in tasks) {
      final subTasks = tasks
          .where((s) => s.parentTask?.id == t.id)
          .map((s) => taskMap[s.id])
          .whereType<Task>()
          .toList();
      if (subTasks.isNotEmpty) {
        taskMap[t.id] = taskMap[t.id]!.copyWith(subTasks: subTasks);
      }
    }

    final infocardMap = <String, Infocard>{};
    for (final ic in infocards) {
      var hydratedInfocard = ic;
      final infocardTimePeriod = timePeriodMap[ic.timePeriod.id];
      if (infocardTimePeriod != null) {
        hydratedInfocard = hydratedInfocard.copyWith(
          timePeriod: infocardTimePeriod,
        );
      }
      infocardMap[ic.id] = hydratedInfocard;
    }

    final infocardsByGoalId = <String, List<Infocard>>{};
    for (final ic in infocardMap.values) {
      if (ic.isDeleted) continue;
      infocardsByGoalId.putIfAbsent(ic.goalId, () => []).add(ic);
    }
    for (final list in infocardsByGoalId.values) {
      list.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    }

    final habitMap = <String, Habit>{};
    for (final h in habits) {
      habitMap[h.id] = h;
    }

    // lookup keyed by goal and question set so hydration is o(1)
    final journalEntryLookup = <(String, String), String>{};
    for (final entry in journalEntries) {
      if (entry.isDeleted) continue;
      final goalId = entry.goalId;
      final questionSetId = entry.guidedJournalQuestionSetId;
      if (goalId != null && questionSetId != null) {
        journalEntryLookup[(goalId, questionSetId)] = entry.id;
      }
    }

    final hydratedGoalsMap = <String, Goal>{};

    return goals
        .map(
          (goal) => _hydrateGoal(
            goal: goal,
            allGoals: goals,
            timePeriodMap: timePeriodMap,
            taskMap: taskMap,
            taskConnectors: taskConnectors,
            infocardsByGoalId: infocardsByGoalId,
            habitMap: habitMap,
            habitConnectors: habitConnectors,
            guidedJournalsByPremadeGoalId: guidedJournalsByPremadeGoalId,
            journalEntryLookup: journalEntryLookup,
            clearedDungeonIds: clearedDungeonIds,
            dungeonNamesById: dungeonNamesById,
            hydratedGoalsMap: hydratedGoalsMap,
          ),
        )
        .toList();
  }

  Goal _hydrateGoal({
    required Goal goal,
    required List<Goal> allGoals,
    required Map<String, TimePeriod> timePeriodMap,
    required Map<String, Task> taskMap,
    required List<TaskGoalConnection> taskConnectors,
    required Map<String, List<Infocard>> infocardsByGoalId,
    required Map<String, Habit> habitMap,
    required List<GoalHabitConnection> habitConnectors,
    required Map<String, List<PremadeGoalGuidedJournal>>
    guidedJournalsByPremadeGoalId,
    required Map<(String, String), String> journalEntryLookup,
    required Set<String> clearedDungeonIds,
    required Map<String, String> dungeonNamesById,
    required Map<String, Goal> hydratedGoalsMap,
  }) {
    if (hydratedGoalsMap.containsKey(goal.id)) {
      return hydratedGoalsMap[goal.id]!;
    }

    var hydratedGoal = goal;

    final dungeonId = goal.premadeDungeonId;
    if (dungeonId != null) {
      hydratedGoal = hydratedGoal.copyWith(
        dungeonName: dungeonNamesById[dungeonId],
        dungeonCleared: clearedDungeonIds.contains(dungeonId),
      );
    }

    final timePeriod = timePeriodMap[goal.timePeriod.id];
    if (timePeriod != null) {
      hydratedGoal = hydratedGoal.copyWith(timePeriod: timePeriod);
    }

    final connectedTaskIds = taskConnectors
        .where((c) => c.goalId == goal.id)
        .map((c) => c.taskId)
        .toList();
    final connectedTasks =
        connectedTaskIds.map((id) => taskMap[id]).whereType<Task>().toList()
          ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    hydratedGoal = hydratedGoal.copyWith(connectedTasks: connectedTasks);

    final connectedInfocards = infocardsByGoalId[goal.id] ?? [];
    hydratedGoal = hydratedGoal.copyWith(
      connectedInfocards: connectedInfocards,
    );

    final connectedHabitIds = habitConnectors
        .where((c) => c.goalId == goal.id)
        .map((c) => c.habitId)
        .toList();
    final connectedHabits = connectedHabitIds
        .map((id) => habitMap[id])
        .whereType<Habit>()
        .toList();
    hydratedGoal = hydratedGoal.copyWith(connectedHabits: connectedHabits);

    // premade goals expose their authored guided journals
    if (goal.premadeGoalId != null) {
      final premadeGuidedJournals =
          guidedJournalsByPremadeGoalId[goal.premadeGoalId] ?? [];
      final guidedJournalStatuses = premadeGuidedJournals.map(
        (gj) {
          final entryId =
              journalEntryLookup[(goal.id, gj.guidedJournalQuestionSetId)];
          return GoalGuidedJournalStatus(
            guidedJournalQuestionSetId: gj.guidedJournalQuestionSetId,
            questionSetName: gj.questionSet?.name ?? '',
            isRequired: gj.isRequired,
            isCompleted: entryId != null,
            journalEntryId: entryId,
          );
        },
      ).toList();
      hydratedGoal = hydratedGoal.copyWith(
        connectedGuidedJournals: guidedJournalStatuses,
      );
    }

    // custom week/month sub-goals get a rotating retrospection journal
    if (goal.premadeGoalId == null) {
      final periodType = hydratedGoal.timePeriod.timePeriodType;
      List<String>? questionSetIds;
      String? questionSetName;
      if (periodType == TimePeriodType.week) {
        questionSetIds = DefaultDbData.weeklyGoalRetrospectionIds;
        questionSetName = 'Weekly Goal Retrospection';
      } else if (periodType == TimePeriodType.month) {
        questionSetIds = DefaultDbData.monthlyGoalRetrospectionIds;
        questionSetName = 'Monthly Goal Retrospection';
      }

      if (questionSetIds != null) {
        // rotate through sets based on how many siblings already finished one
        final parentId = goal.parentGoal?.id;
        var completedSiblingCount = 0;
        if (parentId != null) {
          final siblings = allGoals.where(
            (g) => g.parentGoal?.id == parentId && g.id != goal.id,
          );
          for (final sibling in siblings) {
            for (final qsId in questionSetIds) {
              if (journalEntryLookup.containsKey((sibling.id, qsId))) {
                completedSiblingCount++;
                break;
              }
            }
          }
        }

        final questionSetId =
            questionSetIds[completedSiblingCount % questionSetIds.length];

        // match against any set id so we don't miss a completed entry
        String? matchedEntryId;
        for (final qsId in questionSetIds) {
          final entryId = journalEntryLookup[(goal.id, qsId)];
          if (entryId != null) {
            matchedEntryId = entryId;
            break;
          }
        }

        hydratedGoal = hydratedGoal.copyWith(
          connectedGuidedJournals: [
            GoalGuidedJournalStatus(
              guidedJournalQuestionSetId: questionSetId,
              questionSetName: questionSetName!,
              isRequired: false,
              isCompleted: matchedEntryId != null,
              journalEntryId: matchedEntryId,
            ),
          ],
        );
      }
    }

    if (goal.parentGoal != null) {
      final rawParentGoal = allGoals.firstWhere(
        (g) => g.id == goal.parentGoal!.id,
        orElse: () => goal.parentGoal!,
      );
      final hydratedParentGoal = _hydrateGoal(
        goal: rawParentGoal,
        allGoals: allGoals,
        timePeriodMap: timePeriodMap,
        taskMap: taskMap,
        taskConnectors: taskConnectors,
        infocardsByGoalId: infocardsByGoalId,
        habitMap: habitMap,
        habitConnectors: habitConnectors,
        guidedJournalsByPremadeGoalId: guidedJournalsByPremadeGoalId,
        journalEntryLookup: journalEntryLookup,
        clearedDungeonIds: clearedDungeonIds,
        dungeonNamesById: dungeonNamesById,
        hydratedGoalsMap: hydratedGoalsMap,
      );
      hydratedGoal = hydratedGoal.copyWith(parentGoal: hydratedParentGoal);
    }

    hydratedGoalsMap[goal.id] = hydratedGoal;

    final subGoals =
        allGoals
            .where((g) => g.parentGoal?.id == goal.id)
            .map(
              (subGoal) => _hydrateGoal(
                goal: subGoal,
                allGoals: allGoals,
                timePeriodMap: timePeriodMap,
                taskMap: taskMap,
                taskConnectors: taskConnectors,
                infocardsByGoalId: infocardsByGoalId,
                habitMap: habitMap,
                habitConnectors: habitConnectors,
                guidedJournalsByPremadeGoalId: guidedJournalsByPremadeGoalId,
                journalEntryLookup: journalEntryLookup,
                clearedDungeonIds: clearedDungeonIds,
                dungeonNamesById: dungeonNamesById,
                hydratedGoalsMap: hydratedGoalsMap,
              ),
            )
            .toList()
          ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    hydratedGoal = hydratedGoal.copyWith(subGoals: subGoals);

    hydratedGoalsMap[goal.id] = hydratedGoal;
    return hydratedGoal;
  }

  @override
  Future<Result<Goal?>> getHydratedById(String goalId) async {
    try {
      final hydratedStreamResult = getHydratedStream();
      if (hydratedStreamResult is Failure) {
        return const Failure('Failed to get hydrated stream for goal lookup');
      }

      final hydratedGoals = await hydratedStreamResult.getValue()!.first;
      final match = hydratedGoals
          .where((goal) => goal.id == goalId)
          .firstOrNull;
      return Success(match);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get hydrated goal by id';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> deleteWithSubGoals(Goal goal) async {
    try {
      await _goalDao.deleteWithChildren(goal.id);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete goal with sub-goals';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<List<String>> getAllDescendantIds(String parentGoalId) async {
    return _goalDao.getAllDescendantIdsSync(parentGoalId);
  }

  @override
  Future<String?> getRootGoalId(String goalId) async {
    return _goalDao.getRootGoalIdSync(goalId);
  }
}
