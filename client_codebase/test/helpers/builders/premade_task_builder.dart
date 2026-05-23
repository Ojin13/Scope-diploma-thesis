import 'package:scope/features/goals/domain/models/premade_task.dart';

class PremadeTaskBuilder {
  String _id = 'test-premade-task-id';
  String _name = 'Test Premade Task';
  String _description = 'Test premade task description';
  String _premadeGoalId = 'test-premade-goal-id';
  bool _isDeleted = false;
  PremadeTask? _parentPremadeTask;
  List<PremadeTask> _subTasks = [];
  int _sortOrder = 0;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  PremadeTaskBuilder withId(String id) {
    _id = id;
    return this;
  }

  PremadeTaskBuilder withName(String name) {
    _name = name;
    return this;
  }

  PremadeTaskBuilder withDescription(String description) {
    _description = description;
    return this;
  }

  PremadeTaskBuilder withPremadeGoalId(String id) {
    _premadeGoalId = id;
    return this;
  }

  PremadeTaskBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  PremadeTaskBuilder withParentPremadeTask(PremadeTask parent) {
    _parentPremadeTask = parent;
    return this;
  }

  PremadeTaskBuilder withSubTasks(List<PremadeTask> subTasks) {
    _subTasks = subTasks;
    return this;
  }

  PremadeTaskBuilder withSortOrder(int sortOrder) {
    _sortOrder = sortOrder;
    return this;
  }

  PremadeTaskBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  PremadeTaskBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  PremadeTask build() => PremadeTask(
    id: _id,
    name: _name,
    description: _description,
    premadeGoalId: _premadeGoalId,
    isDeleted: _isDeleted,
    parentPremadeTask: _parentPremadeTask,
    subTasks: _subTasks,
    sortOrder: _sortOrder,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
