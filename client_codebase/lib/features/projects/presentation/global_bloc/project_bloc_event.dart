part of 'project_bloc.dart';

@freezed
sealed class ProjectBlocEvent with _$ProjectBlocEvent {
  const factory ProjectBlocEvent.watchProjects() = _WatchProjectsEvent;

  const factory ProjectBlocEvent.changeSelection(ProjectSelection selection) =
      _ChangeSelectionEvent;

  const factory ProjectBlocEvent.createProject(ProjectCreationDto dto) =
      _CreateProjectEvent;

  const factory ProjectBlocEvent.updateProject(ProjectUpdateDto dto) =
      _UpdateProjectEvent;

  const factory ProjectBlocEvent.deleteProject(DeleteProjectDto dto) =
      _DeleteProjectEvent;
}
