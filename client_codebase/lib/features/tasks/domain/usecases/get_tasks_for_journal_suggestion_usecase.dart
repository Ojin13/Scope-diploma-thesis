import 'package:injectable/injectable.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope/features/tasks/domain/usecases/dto/journal_task_suggestion_dto.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetTasksForJournalSuggestionUsecase
    implements UseCase<Stream<List<Task>>, JournalTaskSuggestionDto> {
  GetTasksForJournalSuggestionUsecase(this.taskRepository);
  final TaskRepository taskRepository;

  @override
  Future<Result<Stream<List<Task>>>> call(JournalTaskSuggestionDto dto) async {
    try {
      final taskStream = taskRepository.getHydratedStream().getValue();

      if (taskStream == null) {
        const msg = 'Failed to fetch task stream for journal suggestions';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final filteredStream = taskStream.map((tasks) {
        return _filterTasksByTimePeriodHierarchy(tasks, dto.timePeriod);
      });

      return Success(filteredStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch tasks for journal suggestions';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  // picks tasks at this period plus one sub-level down.
  // week pulls its day tasks, month pulls its week tasks, year pulls its months.
  List<Task> _filterTasksByTimePeriodHierarchy(
    List<Task> tasks,
    TimePeriod timePeriod,
  ) {
    final uniqueTaskIds = <String>{};
    final filteredTasks = <Task>[];
    final timePeriodType = timePeriod.timePeriodType;
    final dateTime = timePeriod.timeValue;

    switch (timePeriodType) {
      case TimePeriodType.day:
        for (final task in tasks) {
          if (task.timePeriod.timePeriodType == TimePeriodType.day &&
              task.timePeriod.timeValue.isSameDay(dateTime)) {
            if (uniqueTaskIds.add(task.id)) {
              filteredTasks.add(task);
            }
          }
        }

      case TimePeriodType.week:
        final startOfWeek = dateTime.getStartOfWeek();
        final endOfWeek = dateTime.getEndOfWeek();

        for (final task in tasks) {
          if ((task.timePeriod.timePeriodType == TimePeriodType.week &&
                  task.timePeriod.timeValue.isInSameWeekAs(dateTime)) ||
              (task.timePeriod.timePeriodType == TimePeriodType.day &&
                  task.timePeriod.timeValue.isBetween(
                    start: startOfWeek,
                    end: endOfWeek,
                  ))) {
            if (uniqueTaskIds.add(task.id)) {
              filteredTasks.add(task);
            }
          }
        }

      case TimePeriodType.month:
        final startOfMonth = dateTime.getStartOfMonth();
        final endOfMonth = dateTime.getEndOfMonth();

        for (final task in tasks) {
          if ((task.timePeriod.timePeriodType == TimePeriodType.month &&
                  task.timePeriod.timeValue.isInSameMonthAs(dateTime)) ||
              (task.timePeriod.timePeriodType == TimePeriodType.week &&
                  task.timePeriod.timeValue.isBetween(
                    start: startOfMonth,
                    end: endOfMonth,
                  ))) {
            if (uniqueTaskIds.add(task.id)) {
              filteredTasks.add(task);
            }
          }
        }

      case TimePeriodType.year:
        for (final task in tasks) {
          if ((task.timePeriod.timePeriodType == TimePeriodType.year &&
                  task.timePeriod.timeValue.year == dateTime.year) ||
              (task.timePeriod.timePeriodType == TimePeriodType.month &&
                  task.timePeriod.timeValue.year == dateTime.year)) {
            if (uniqueTaskIds.add(task.id)) {
              filteredTasks.add(task);
            }
          }
        }
    }

    // completed first, then longer periods first
    filteredTasks.sort((a, b) {
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? -1 : 1;
      }
      return b.timePeriod.timePeriodType.index.compareTo(
        a.timePeriod.timePeriodType.index,
      );
    });

    return filteredTasks;
  }
}
