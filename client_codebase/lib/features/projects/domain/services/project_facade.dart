import 'package:injectable/injectable.dart';
import 'package:scope/features/projects/domain/usecases/crud/create_project_usecase.dart';
import 'package:scope/features/projects/domain/usecases/crud/delete_project_usecase.dart';
import 'package:scope/features/projects/domain/usecases/crud/get_all_projects_usecase.dart';
import 'package:scope/features/projects/domain/usecases/crud/update_project_usecase.dart';

@injectable
class ProjectFacade {
  ProjectFacade(
    this.createProjectUsecase,
    this.updateProjectUsecase,
    this.deleteProjectUsecase,
    this.getAllProjectsUsecase,
  );

  final CreateProjectUsecase createProjectUsecase;
  final UpdateProjectUsecase updateProjectUsecase;
  final DeleteProjectUsecase deleteProjectUsecase;
  final GetAllProjectsUsecase getAllProjectsUsecase;
}
