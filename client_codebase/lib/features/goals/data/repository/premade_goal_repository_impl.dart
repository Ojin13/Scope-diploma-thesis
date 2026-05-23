import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_goal_source_factory.dart';
import 'package:scope/features/goals/domain/models/premade_goal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_guided_journal.dart';
import 'package:scope/features/goals/domain/models/premade_goal_habit_connection.dart';
import 'package:scope/features/goals/domain/models/premade_goal_search.dart';
import 'package:scope/features/goals/domain/models/premade_infocard.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_guided_journal_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_habit_connector_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_goal_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_infocard_repository.dart';
import 'package:scope/features/goals/domain/repository/premade_task_repository.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope/features/habits/domain/repository/premade_habit_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_goal_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@LazySingleton(as: PremadeGoalRepository)
class PremadeGoalRepositoryImpl
    extends MultiSourceRepository<PremadeGoal, PremadeGoalsTableData>
    implements PremadeGoalRepository {
  PremadeGoalRepositoryImpl(
    PremadeGoalDao premadeGoalDao,
    this._premadeTaskRepo,
    this._premadeInfocardRepo,
    this._premadeGuidedJournalRepo,
    this._premadeHabitRepo,
    this._premadeGoalHabitConnectorRepo,
  ) : super(
        localDbDataSource: PremadeGoalSourceFactory.createSource(
          premadeGoalDao,
        ),
      );
  final PremadeTaskRepository _premadeTaskRepo;
  final PremadeInfocardRepository _premadeInfocardRepo;
  final PremadeGoalGuidedJournalRepository _premadeGuidedJournalRepo;
  final PremadeHabitRepository _premadeHabitRepo;
  final PremadeGoalHabitConnectorRepository _premadeGoalHabitConnectorRepo;

  @override
  Result<Stream<List<PremadeGoal>>> getHydratedStream() {
    try {
      final premadeGoalStream = getStream().getValue();
      final hydratedTaskStream = _premadeTaskRepo
          .getHydratedStreamByGoalId()
          .getValue();
      final hydratedInfocardStream = _premadeInfocardRepo
          .getHydratedStreamByGoalId()
          .getValue();
      final hydratedGuidedJournalStream = _premadeGuidedJournalRepo
          .getHydratedStreamByGoalId()
          .getValue();
      final premadeHabitStream = _premadeHabitRepo.getStream().getValue();
      final habitConnectorStream = _premadeGoalHabitConnectorRepo
          .getStream()
          .getValue();

      if ([
        premadeGoalStream,
        hydratedTaskStream,
        hydratedInfocardStream,
        hydratedGuidedJournalStream,
        premadeHabitStream,
        habitConnectorStream,
      ].any((stream) => stream == null)) {
        return const Failure(
          'Failed to fetch all necessary streams for premade goal hydration',
        );
      }

      final hydratedStream =
          CombineLatestStream.combine6<
            List<PremadeGoal>,
            Map<String, List<PremadeTask>>,
            Map<String, List<PremadeInfocard>>,
            Map<String, List<PremadeGoalGuidedJournal>>,
            List<PremadeHabit>,
            List<PremadeGoalHabitConnection>,
            List<PremadeGoal>
          >(
            premadeGoalStream!,
            hydratedTaskStream!,
            hydratedInfocardStream!,
            hydratedGuidedJournalStream!,
            premadeHabitStream!,
            habitConnectorStream!,
            _hydratePremadeGoals,
          );

      return Success(hydratedStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch hydrated stream of premade goals';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  List<PremadeGoal> _hydratePremadeGoals(
    List<PremadeGoal> premadeGoals,
    Map<String, List<PremadeTask>> hydratedTasksByGoalId,
    Map<String, List<PremadeInfocard>> infocardsByGoalId,
    Map<String, List<PremadeGoalGuidedJournal>> guidedJournalsByGoalId,
    List<PremadeHabit> premadeHabits,
    List<PremadeGoalHabitConnection> habitConnectors,
  ) {
    final premadeHabitMap = <String, PremadeHabit>{};
    for (final habit in premadeHabits) {
      if (!habit.isDeleted) {
        premadeHabitMap[habit.id] = habit;
      }
    }

    final habitsByGoalId = <String, List<PremadeHabit>>{};
    for (final connector in habitConnectors) {
      final habit = premadeHabitMap[connector.premadeHabitId];
      if (habit != null) {
        habitsByGoalId
            .putIfAbsent(connector.premadeGoalId, () => [])
            .add(habit);
      }
    }

    final hydratedGoals = premadeGoals.map((goal) {
      var hydratedGoal = goal;

      final tasks = hydratedTasksByGoalId[goal.id] ?? [];
      hydratedGoal = hydratedGoal.copyWith(connectedTasks: tasks);

      final infocards = infocardsByGoalId[goal.id] ?? [];
      hydratedGoal = hydratedGoal.copyWith(connectedInfocards: infocards);

      final guidedJournals = guidedJournalsByGoalId[goal.id] ?? [];
      hydratedGoal = hydratedGoal.copyWith(
        connectedGuidedJournals: guidedJournals,
      );

      final habits = habitsByGoalId[goal.id] ?? [];
      return hydratedGoal.copyWith(connectedHabits: habits);
    }).toList();

    // recursive build so year to month to week all propagate correctly
    final childrenByParentId = <String, List<PremadeGoal>>{};
    for (final goal in hydratedGoals) {
      if (goal.parentPremadeGoal != null) {
        childrenByParentId
            .putIfAbsent(goal.parentPremadeGoal!.id, () => [])
            .add(goal);
      }
    }

    PremadeGoal buildTree(PremadeGoal goal) {
      final children = childrenByParentId[goal.id];
      if (children == null || children.isEmpty) {
        return goal;
      }
      final sortedChildren = [...children]
        ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      return goal.copyWith(
        subGoals: sortedChildren.map(buildTree).toList(),
      );
    }

    return hydratedGoals
        .where((goal) => goal.parentPremadeGoal == null)
        .map(buildTree)
        .toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
  }

  @override
  Future<Result<PremadeGoal?>> getHydratedById(String premadeGoalId) async {
    try {
      final hydratedStreamResult = getHydratedStream();
      if (hydratedStreamResult is Failure) {
        return const Failure(
          'Failed to get hydrated stream for premade goal lookup',
        );
      }

      final hydratedGoals = await hydratedStreamResult.getValue()!.first;
      final match = hydratedGoals.findById(premadeGoalId);
      return Success(match);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get hydrated premade goal by ID';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<PremadeGoal>> changeUsageCount(
    String premadeGoalId,
    int increment,
  ) async {
    try {
      final result = await getById(premadeGoalId);

      switch (result) {
        case Success(:final value):
          final newCount = (value.numberOfUsers + increment)
              .clamp(0, double.infinity)
              .toInt();
          final updatedGoal = value.copyWith(
            numberOfUsers: newCount,
            updatedAtUtc: MockableDate.utcNow(),
          );
          return await update(updatedGoal);

        case Failure():
          return const Failure('Premade goal not found');
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to change premade goal usage count';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
