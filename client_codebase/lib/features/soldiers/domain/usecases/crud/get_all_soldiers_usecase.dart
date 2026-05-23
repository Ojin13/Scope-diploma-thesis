import 'package:injectable/injectable.dart';
import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope/features/soldiers/domain/repository/soldier_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllSoldiersUseCase
    implements UseCase<Stream<List<Soldier>>, NoParams> {
  GetAllSoldiersUseCase(this._soldierRepository);
  final SoldierRepository _soldierRepository;

  @override
  Future<Result<Stream<List<Soldier>>>> call(_) async {
    try {
      return _soldierRepository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch soldiers';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
