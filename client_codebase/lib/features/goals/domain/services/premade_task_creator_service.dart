import 'package:injectable/injectable.dart';
import 'package:scope/features/goals/domain/models/infocard.dart';
import 'package:scope/features/goals/domain/models/premade_infocard.dart';
import 'package:scope/features/goals/domain/models/premade_task.dart';
import 'package:scope/features/goals/domain/repository/infocard_repository.dart';
import 'package:scope/features/goals/domain/repository/task_goal_connector_repository.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/utils/mockable_date.dart';

// tasks inherit the parent goal's time period, day resolution lives in
// day container sub-goals not task-level offsets
@injectable
class PremadeTaskCreatorService {
  PremadeTaskCreatorService(
    this._taskRepository,
    this._taskGoalConnectorRepository,
    this._infocardRepository,
  );

  final TaskRepository _taskRepository;
  final TaskGoalConnectorRepository _taskGoalConnectorRepository;
  final InfocardRepository _infocardRepository;

  Future<void> createTasksForGoal({
    required List<PremadeTask> premadeTasks,
    required String goalId,
    required TimePeriod parentTimePeriod,
  }) async {
    for (final premadeTask in premadeTasks) {
      final taskId = await _createTaskFromPremade(
        premadeTask: premadeTask,
        timePeriod: parentTimePeriod,
        parentTaskId: null,
      );

      final linkResult = await _taskGoalConnectorRepository.addConnection(
        goalId,
        taskId,
      );
      if (linkResult is Failure) {
        throw Exception('Failed to link task to goal');
      }

      await _createSubTasksRecursively(
        subTasks: premadeTask.subTasks,
        parentTaskId: taskId,
        timePeriod: parentTimePeriod,
      );
    }
  }

  Future<String> _createTaskFromPremade({
    required PremadeTask premadeTask,
    required TimePeriod timePeriod,
    required String? parentTaskId,
  }) async {
    final taskId = createUuid();

    final task = Task(
      id: taskId,
      name: premadeTask.name,
      description: premadeTask.description,
      isCompleted: false,
      isDeleted: false,
      parentTask: parentTaskId != null ? Task.empty(parentTaskId) : null,
      subTasks: [],
      timePeriod: timePeriod,
      sortOrder: premadeTask.sortOrder,
      createdAt: MockableDate.localNow(),
      premadeTaskId: premadeTask.id,
    );

    final result = await _taskRepository.create(task);
    if (result is Failure) {
      throw Exception('Failed to create task: ${premadeTask.name}');
    }

    return taskId;
  }

  Future<void> _createSubTasksRecursively({
    required List<PremadeTask> subTasks,
    required String parentTaskId,
    required TimePeriod timePeriod,
  }) async {
    for (final premadeSubTask in subTasks) {
      final subTaskId = await _createTaskFromPremade(
        premadeTask: premadeSubTask,
        timePeriod: timePeriod,
        parentTaskId: parentTaskId,
      );

      await _createSubTasksRecursively(
        subTasks: premadeSubTask.subTasks,
        parentTaskId: subTaskId,
        timePeriod: timePeriod,
      );
    }
  }

  Future<void> createInfocardsForGoal({
    required List<PremadeInfocard> premadeInfocards,
    required String goalId,
    required TimePeriod parentTimePeriod,
  }) async {
    for (final premadeInfocard in premadeInfocards) {
      await _createInfocardFromPremade(
        premadeInfocard: premadeInfocard,
        timePeriod: parentTimePeriod,
        goalId: goalId,
      );
    }
  }

  Future<String> _createInfocardFromPremade({
    required PremadeInfocard premadeInfocard,
    required TimePeriod timePeriod,
    required String goalId,
  }) async {
    final infocardId = createUuid();

    final infocard = Infocard(
      id: infocardId,
      name: premadeInfocard.name,
      content: premadeInfocard.content,
      isRead: false,
      timePeriod: timePeriod,
      imagePath: premadeInfocard.imagePath,
      sortOrder: premadeInfocard.sortOrder,
      goalId: goalId,
      isDeleted: false,
      createdAt: MockableDate.localNow(),
    );

    final result = await _infocardRepository.create(infocard);
    if (result is Failure) {
      throw Exception('Failed to create infocard: ${premadeInfocard.name}');
    }

    return infocardId;
  }
}
