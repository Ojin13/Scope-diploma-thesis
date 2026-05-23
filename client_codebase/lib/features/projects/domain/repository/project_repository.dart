import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope_core/scope_core.dart';

abstract class ProjectRepository extends BaseRepository<Project> {
  Future<Result<void>> saveFromRemote(Project project);
}
