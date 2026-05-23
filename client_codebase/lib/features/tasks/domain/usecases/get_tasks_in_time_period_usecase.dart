import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope/features/tasks/domain/models/task.dart';
import 'package:scope/features/tasks/domain/repository/task_repository.dart';
import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetTasksInTimePeriodUsecase
    implements
        UseCase<
          Stream<Map<TimePeriodType, Map<String, List<Task>>>>,
          NoParams
        > {
  GetTasksInTimePeriodUsecase(
    this.taskRepository,
    this.timePeriodRepository,
  );
  final TaskRepository taskRepository;
  final TimePeriodRepository timePeriodRepository;

  @override
  Future<Result<Stream<Map<TimePeriodType, Map<String, List<Task>>>>>> call(
    _,
  ) async {
    try {
      final taskStream = taskRepository.getHydratedStream().getValue();
      final timePeriodStream = timePeriodRepository.getStream().getValue();

      if (taskStream == null || timePeriodStream == null) {
        const msg = 'Failed to fetch all necessary streams for task hydration';
        LoggerService.logError(msg);
        return const Failure(msg);
      }

      final combinedStream =
          CombineLatestStream.combine2<
            List<Task>,
            List<TimePeriod>,
            Map<TimePeriodType, Map<String, List<Task>>>
          >(taskStream, timePeriodStream, (tasks, timePeriods) {
            final groupedTasks = <TimePeriodType, Map<String, List<Task>>>{};

            for (final timePeriod in timePeriods) {
              final tasksForPeriod = tasks
                  .where((task) => task.timePeriod.id == timePeriod.id)
                  .toList();

              if (tasksForPeriod.isNotEmpty) {
                final typeMap = groupedTasks.putIfAbsent(
                  timePeriod.timePeriodType,
                  () => {},
                );

                for (final task in tasksForPeriod) {
                  typeMap
                      .putIfAbsent(
                        timePeriod.timeValue.toReadableDate(),
                        () => [],
                      )
                      .add(task);
                }
              }
            }

            return groupedTasks;
          });

      return Success(combinedStream);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch tasks in time period';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
