import 'package:injectable/injectable.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllProjectsUsecase
    implements UseCase<Stream<List<Project>>, NoParams> {
  GetAllProjectsUsecase(this._projectRepository);
  final ProjectRepository _projectRepository;

  @override
  Future<Result<Stream<List<Project>>>> call(NoParams params) async {
    try {
      return _projectRepository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch projects';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
