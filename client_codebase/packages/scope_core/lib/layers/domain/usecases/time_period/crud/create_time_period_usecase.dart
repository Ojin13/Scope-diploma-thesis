import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/usecases/time_period/dto/time_period_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class CreateTimePeriodUsecase implements UseCase<void, TimePeriodDto> {
  CreateTimePeriodUsecase(this.timePeriodRepository);
  TimePeriodRepository timePeriodRepository;

  @override
  Future<Result<void>> call(TimePeriodDto dto) async {
    LoggerService.logDebug(
      'CreateTimePeriodUsecase: creating time period '
      'type=${dto.timePeriodType.name} value=${dto.timePeriodValue}',
    );
    try {
      // Time periods are global, no user ownership.
      final timePeriodId = TimePeriod.generateId(
        timePeriodType: dto.timePeriodType,
        timeValue: dto.timePeriodValue,
      );

      final newTimePeriod = TimePeriod(
        id: timePeriodId,
        timePeriodType: dto.timePeriodType,
        timeValue: dto.timePeriodValue,
        isDeleted: false,
      );

      return await timePeriodRepository.create(newTimePeriod);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create time period';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
