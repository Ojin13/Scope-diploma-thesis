import 'package:injectable/injectable.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope/features/projects/domain/usecases/dto/project_update_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class UpdateProjectUsecase implements UseCase<void, ProjectUpdateDto> {
  UpdateProjectUsecase(this._projectRepository);
  final ProjectRepository _projectRepository;

  @override
  Future<Result<void>> call(ProjectUpdateDto dto) async {
    LoggerService.logDebug(
      'UpdateProjectUsecase: updating project projectId=${dto.project.id}',
    );
    try {
      final updatedProject = dto.project.copyWith(
        name: dto.name ?? dto.project.name,
        description: dto.description ?? dto.project.description,
      );

      final result = await _projectRepository.update(updatedProject);

      if (result is Failure) {
        throw Exception('Failed to update project');
      }

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to update project';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
