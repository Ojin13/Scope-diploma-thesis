import 'package:injectable/injectable.dart';
import 'package:scope/features/arena/domain/models/arena_fight.dart';
import 'package:scope/features/arena/domain/repository/arena_fight_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllArenaFightsUseCase
    implements UseCase<Stream<List<ArenaFight>>, NoParams> {
  GetAllArenaFightsUseCase(this._repository);
  final ArenaFightRepository _repository;

  @override
  Future<Result<Stream<List<ArenaFight>>>> call(_) async {
    try {
      return _repository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch arena fights';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
