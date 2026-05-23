import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/domain/usecases/complete_checklist_item_usecase.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/repository/project_repository.dart';
import 'package:scope/features/projects/domain/usecases/dto/project_creation_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

@injectable
class CreateProjectUsecase implements UseCase<Project, ProjectCreationDto> {
  CreateProjectUsecase(
    this._projectRepository,
    this._analyticsService,
    this._completeChecklistItemUseCase,
  );
  final ProjectRepository _projectRepository;
  final AnalyticsService _analyticsService;
  final CompleteChecklistItemUseCase _completeChecklistItemUseCase;

  @override
  Future<Result<Project>> call(ProjectCreationDto dto) async {
    LoggerService.logDebug('CreateProjectUsecase: creating project');
    try {
      final projectId = createUuid();
      final now = MockableDate.localNow();

      final newProject = Project(
        id: projectId,
        name: dto.name,
        description: dto.description,
        isDeleted: false,
        createdAt: now,
      );

      final result = await _projectRepository.create(newProject);

      if (result is Failure) {
        throw Exception('Failed to create project');
      }

      if (result is Success) {
        unawaited(
          _analyticsService.logEvent(
            const AnalyticsEvent.projectCreated(),
          ),
        );

        unawaited(
          _completeChecklistItemUseCase(ChecklistItemType.createFirstProject),
        );
      }

      return result;
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to create project';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
