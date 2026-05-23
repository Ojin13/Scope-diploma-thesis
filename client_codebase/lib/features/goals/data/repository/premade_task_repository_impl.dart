import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/data/data_source_factories/premade_task_source_factory.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope/features/goals/domain/repository/premade_task_repository.dart';
import 'package:scope_core/layers/data/local/daos/goals/premade_task_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: PremadeTaskRepository)
class PremadeTaskRepositoryImpl
    extends MultiSourceRepository<PremadeTask, PremadeTasksTableData>
    implements PremadeTaskRepository {
  PremadeTaskRepositoryImpl(
    PremadeTaskDao premadeTaskDao,
  ) : super(
        localDbDataSource: PremadeTaskSourceFactory.createSource(
          premadeTaskDao,
        ),
      );

  @override
  Result<Stream<Map<String, List<PremadeTask>>>> getHydratedStreamByGoalId() {
    try {
      final taskStream = getStream().getValue();

      if (taskStream == null) {
        return const Failure(
          'Failed to fetch premade task stream for hydration',
        );
      }

      final hydratedStream = taskStream.map(_buildHydratedTasksByGoalId);
      return Success(hydratedStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create hydrated premade task stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  Map<String, List<PremadeTask>> _buildHydratedTasksByGoalId(
    List<PremadeTask> premadeTasks,
  ) {
    final allTasksMap = <String, PremadeTask>{};
    final topLevelTasksByGoalId = <String, List<PremadeTask>>{};

    for (final task in premadeTasks) {
      if (task.isDeleted) continue;
      allTasksMap[task.id] = task;

      if (task.parentPremadeTask == null) {
        topLevelTasksByGoalId
            .putIfAbsent(task.premadeGoalId, () => [])
            .add(task);
      }
    }

    for (final task in allTasksMap.values) {
      if (task.parentPremadeTask != null) {
        final parentId = task.parentPremadeTask!.id;
        final parent = allTasksMap[parentId];
        if (parent != null) {
          allTasksMap[parentId] = parent.copyWith(
            subTasks: [...parent.subTasks, task],
          );
        }
      }
    }

    final hydratedTasksByGoalId = <String, List<PremadeTask>>{};
    for (final entry in topLevelTasksByGoalId.entries) {
      hydratedTasksByGoalId[entry.key] =
          entry.value
              .map((task) => _hydrateTaskSubTasks(task, allTasksMap))
              .toList()
            ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
    }

    return hydratedTasksByGoalId;
  }

  PremadeTask _hydrateTaskSubTasks(
    PremadeTask task,
    Map<String, PremadeTask> allTasks,
  ) {
    final hydratedTask = allTasks[task.id] ?? task;
    if (hydratedTask.subTasks.isEmpty) {
      return hydratedTask;
    }

    final hydratedSubTasks =
        hydratedTask.subTasks
            .map((subTask) => _hydrateTaskSubTasks(subTask, allTasks))
            .toList()
          ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    return hydratedTask.copyWith(subTasks: hydratedSubTasks);
  }
}
