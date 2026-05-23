import 'package:injectable/injectable.dart';
import 'package:scope/features/adventure_board/domain/models/adventure_quest.dart';
import 'package:scope/features/adventure_board/domain/repository/adventure_quest_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllAdventureQuestsUseCase
    implements UseCase<Stream<List<AdventureQuest>>, NoParams> {
  GetAllAdventureQuestsUseCase(this._repository);
  final AdventureQuestRepository _repository;

  @override
  Future<Result<Stream<List<AdventureQuest>>>> call(_) async {
    try {
      return _repository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch adventure quests';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
