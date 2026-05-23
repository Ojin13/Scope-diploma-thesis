import 'package:injectable/injectable.dart';
import 'package:scope/features/habits/domain/repository/habit_unit_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class DeleteHabitUnitUseCase implements UseCase<void, String> {
  DeleteHabitUnitUseCase(this._habitUnitRepository);
  final HabitUnitRepository _habitUnitRepository;

  @override
  Future<Result<void>> call(String unitId) async {
    LoggerService.logDebug(
      'DeleteHabitUnitUseCase: archiving habitUnit=$unitId',
    );
    try {
      final result = await _habitUnitRepository.archive(unitId);

      switch (result) {
        case Success():
          LoggerService.logDebug('Archived custom habit unit: $unitId');
          return const Success(null);
        case Failure(:final message):
          LoggerService.logError('Failed to archive habit unit', message);
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to archive custom habit unit';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
