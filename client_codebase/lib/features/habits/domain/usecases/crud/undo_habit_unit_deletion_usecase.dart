import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/models/habit_unit.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope_core/layers/domain/usecases/base_usecase.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class UndoHabitUnitDeletionUseCase implements UseCase<HabitUnit, String> {
  UndoHabitUnitDeletionUseCase(this._habitUnitRepository);
  final HabitUnitRepository _habitUnitRepository;

  @override
  Future<Result<HabitUnit>> call(String unitId) async {
    LoggerService.logDebug(
      'UndoHabitUnitDeletionUseCase: unarchiving habitUnit=$unitId',
    );
    try {
      final result = await _habitUnitRepository.unarchive(unitId);

      if (result is Failure) {
        throw Exception('Failed to unarchive habit unit');
      }

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to unarchive habit unit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
