import 'package:injectable/injectable.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope/features/soldiers/domain/usecases/dto/soldier_update_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UpdateSoldierUseCase implements UseCase<Soldier, SoldierUpdateDto> {
  UpdateSoldierUseCase(this._soldierRepository);
  final SoldierRepository _soldierRepository;

  @override
  Future<Result<Soldier>> call(SoldierUpdateDto dto) async {
    LoggerService.logDebug(
      'UpdateSoldierUseCase: updating soldier soldierId=${dto.soldierId}',
    );
    try {
      final existingResult = await _soldierRepository.getById(dto.soldierId);

      switch (existingResult) {
        case Success(value: final existingSoldier):
          final updatedSoldier = existingSoldier.copyWith(name: dto.name);

          final result = await _soldierRepository.update(updatedSoldier);

          switch (result) {
            case Success(:final value):
              LoggerService.logDebug('Updated soldier id=${value.id}');
              return Success(value);
            case Failure(:final message):
              LoggerService.logError('Failed to update soldier', message);
              return Failure(message);
          }
        case Failure(:final message):
          LoggerService.logError(
            'Failed to get soldier for update',
            message,
          );
          return Failure(message);
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update soldier';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
