import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetAllHabitUnitsUsecase
    implements UseCase<Stream<List<HabitUnit>>, NoParams> {
  GetAllHabitUnitsUsecase(this.habitUnitRepository);
  HabitUnitRepository habitUnitRepository;

  @override
  Future<Result<Stream<List<HabitUnit>>>> call(_) async {
    try {
      return habitUnitRepository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch habit units';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
