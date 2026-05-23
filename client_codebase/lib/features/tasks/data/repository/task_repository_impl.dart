import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/goals/domain/models/task_goal_connection.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope/features/tasks/data/data_source_factories/task_source_factory.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/layers/data/local/daos/tasks/task_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: TaskRepository)
class TaskRepositoryImpl extends MultiSourceRepository<Task, TasksTableData>
    implements TaskRepository {
  TaskRepositoryImpl(
    TaskDao taskDao,
    this.timePeriodRepo,
    this._taskGoalConnectorRepo,
    this._projectRepo,
  ) : super(localDbDataSource: TaskSourceFactory.createSource(taskDao));
  final TimePeriodRepository timePeriodRepo;
  final TaskGoalConnectorRepository _taskGoalConnectorRepo;
  final ProjectRepository _projectRepo;

  @override
  Result<Stream<List<Task>>> getHydratedStream() {
    try {
      final originalTaskStream = getStream().getValue();
      final timePeriodStream = timePeriodRepo.getStream().getValue();
      final taskGoalConnectorStream = _taskGoalConnectorRepo
          .getStream()
          .getValue();
      final projectStream = _projectRepo.getStream().getValue();

      if ([
        originalTaskStream,
        timePeriodStream,
        taskGoalConnectorStream,
        projectStream,
      ].any((stream) => stream == null)) {
        const msg = 'Failed to fetch all necessary streams for task hydration';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final hydratedTaskStream =
          CombineLatestStream.combine4<
            List<Task>,
            List<TimePeriod>,
            List<TaskGoalConnection>,
            List<Project>,
            List<Task>
          >(
            originalTaskStream!,
            timePeriodStream!,
            taskGoalConnectorStream!,
            projectStream!,
            _hydrateTasks,
          );

      return Success(hydratedTaskStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch hydrated stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  List<Task> _hydrateTasks(
    List<Task> tasks,
    List<TimePeriod> timePeriods,
    List<TaskGoalConnection> taskGoalConnectors,
    List<Project> projects,
  ) {
    final timePeriodMap = <String, TimePeriod>{
      for (final timePeriod in timePeriods) timePeriod.id: timePeriod,
    };
    final taskGoalMap = <String, String>{
      for (final connector in taskGoalConnectors)
        connector.taskId: connector.goalId,
    };
    final projectMap = <String, Project>{
      for (final project in projects) project.id: project,
    };
    final hydratedTasksMap = <String, Task>{};

    return tasks
        .map(
          (task) => _hydrateTask(
            task: task,
            allTasks: tasks,
            timePeriodMap: timePeriodMap,
            taskGoalMap: taskGoalMap,
            projectMap: projectMap,
            hydratedTasksMap: hydratedTasksMap,
          ),
        )
        .toList();
  }

  Task _hydrateTask({
    required Task task,
    required List<Task> allTasks,
    required Map<String, TimePeriod> timePeriodMap,
    required Map<String, String> taskGoalMap,
    required Map<String, Project> projectMap,
    required Map<String, Task> hydratedTasksMap,
  }) {
    if (hydratedTasksMap.containsKey(task.id)) {
      return hydratedTasksMap[task.id]!;
    }

    var hydratedTask = task;

    final timePeriod = timePeriodMap[task.timePeriod.id];
    if (timePeriod != null) {
      hydratedTask = hydratedTask.copyWith(timePeriod: timePeriod);
    }

    final linkedGoalId = taskGoalMap[task.id];
    if (linkedGoalId != null) {
      hydratedTask = hydratedTask.copyWith(
        linkedGoal: Goal.empty(linkedGoalId),
      );
    }

    if (task.project != null) {
      final hydratedProject = projectMap[task.project!.id];
      if (hydratedProject != null) {
        hydratedTask = hydratedTask.copyWith(project: hydratedProject);
      }
    }

    if (task.parentTask != null) {
      final rawParentTask = allTasks.firstWhere(
        (t) => t.id == task.parentTask!.id,
        orElse: () => task.parentTask!,
      );
      // hydrate parent recursively so its timePeriod is populated
      final hydratedParentTask = _hydrateTask(
        task: rawParentTask,
        allTasks: allTasks,
        timePeriodMap: timePeriodMap,
        taskGoalMap: taskGoalMap,
        projectMap: projectMap,
        hydratedTasksMap: hydratedTasksMap,
      );

      hydratedTask = hydratedTask.copyWith(parentTask: hydratedParentTask);
    }

    hydratedTasksMap[task.id] = hydratedTask;

    final subTasks = allTasks
        .where((t) => t.parentTask?.id == task.id)
        .map(
          (subTask) => _hydrateTask(
            task: subTask,
            allTasks: allTasks,
            timePeriodMap: timePeriodMap,
            taskGoalMap: taskGoalMap,
            projectMap: projectMap,
            hydratedTasksMap: hydratedTasksMap,
          ),
        )
        .toList();
    hydratedTask = hydratedTask.copyWith(subTasks: subTasks);
    hydratedTasksMap[task.id] = hydratedTask;

    return hydratedTask;
  }

  @override
  Future<Result<int>> completeAllSubTasks(Task parentTask) async {
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      final newlyCompletedCount = await taskDao.completeAllSubTasks(
        parentTask.id,
      );
      return Success(newlyCompletedCount);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to complete all sub-tasks';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> deleteWithSubtasks(
    Task task, {
    String? operationId,
  }) async {
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      final deletionWithSubtaskResult = await taskDao.deleteWithChildren(
        task.id,
        operationId: operationId,
      );
      return Success(deletionWithSubtaskResult);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete task with subtasks';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> unlinkSubtasks(Task task) async {
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      await taskDao.unlinkSubtasks(task.id);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to unlink subtasks';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> updateTimePeriodWithSubtasks(
    Task task,
    TimePeriod newTimePeriod,
  ) async {
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      await taskDao.updateTimePeriodIdWithSubtasks(task.id, newTimePeriod.id);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update time period for task and subtasks';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> unlinkParentTask(Task task) async {
    final result = await updateWithNulls(task);
    return switch (result) {
      Success() => const Success(null),
      Failure(:final message) => Failure(message),
    };
  }

  @override
  Future<Result<void>> restoreWithSubtasks(
    Task task, {
    String? parentOperationId,
  }) async {
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      await taskDao.restoreWithSubtasks(
        task.id,
        parentOperationId: parentOperationId,
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to restore task with subtasks';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<int>> clearProjectIdForProject(String projectId) async {
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      final count = await taskDao.clearProjectIdForProject(projectId);
      return Success(count);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to clear projectId for tasks in project';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<int>> clearPremadeTaskIdForTasks(List<String> taskIds) async {
    if (taskIds.isEmpty) return const Success(0);
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      final count = await taskDao.clearPremadeTaskIdForTasks(taskIds);
      return Success(count);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to clear premadeTaskId for tasks';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<List<String>>> getTaskIdsByProjectId(String projectId) async {
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      final taskIds = await taskDao.getTaskIdsByProjectId(projectId);
      return Success(taskIds);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get task IDs for project';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<List<String>>> getAllDescendantIds(
    List<String> parentIds,
  ) async {
    if (parentIds.isEmpty) return const Success([]);
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      final descendantIds = await taskDao.getAllDescendantIds(parentIds);
      return Success(descendantIds);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get descendant task IDs';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<int>> deleteAllInProject(String projectId) async {
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      final count = await taskDao.deleteAllInProject(projectId);
      return Success(count);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete all tasks in project';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> deleteByIdsWithSubtasks(List<String> taskIds) async {
    if (taskIds.isEmpty) return const Success(null);
    try {
      final taskDao = localDbDataSource!.localSourceDao as TaskDao;
      for (final taskId in taskIds) {
        await taskDao.deleteWithChildren(taskId);
      }
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to delete tasks by IDs with subtasks';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
