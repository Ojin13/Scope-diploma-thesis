import 'package:injectable/injectable.dart';
import 'package:scope/features/battle/domain/models/dungeon_fight.dart';
import 'package:scope/features/battle/domain/repository/dungeon_fight_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllDungeonFightsUseCase
    implements UseCase<Stream<List<DungeonFight>>, NoParams> {
  GetAllDungeonFightsUseCase(this._repository);
  final DungeonFightRepository _repository;

  @override
  Future<Result<Stream<List<DungeonFight>>>> call(_) async {
    try {
      return _repository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch dungeon fights';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
