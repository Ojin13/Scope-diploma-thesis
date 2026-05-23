import 'package:injectable/injectable.dart';
import 'package:scope/features/projects/data/data_source_factories/project_source_factory.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope_core/layers/data/local/daos/projects/project_dao.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@LazySingleton(as: ProjectRepository)
class ProjectRepositoryImpl
    extends MultiSourceRepository<Project, ProjectsTableData>
    implements ProjectRepository {
  ProjectRepositoryImpl(ProjectDao projectDao)
    : super(localDbDataSource: ProjectSourceFactory.createSource(projectDao));

  @override
  Future<Result<void>> saveFromRemote(Project project) async {
    try {
      await localDbDataSource!.upsertFromRemote(project);
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to save project from remote';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
