import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope/features/projects/domain/models/project_selection.dart';
import 'package:scope/features/projects/domain/services/project_facade.dart';
import 'package:scope/features/projects/domain/usecases/dto/delete_project_dto.dart';
import 'package:scope/features/projects/domain/usecases/dto/project_creation_dto.dart';
import 'package:scope/features/projects/domain/usecases/dto/project_update_dto.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'project_bloc.freezed.dart';
part 'project_bloc_event.dart';
part 'project_bloc_state.dart';

@singleton
class ProjectBloc extends Bloc<ProjectBlocEvent, ProjectBlocState> {
  ProjectBloc({
    required ProjectFacade projectFacade,
    required SnackBarService snackBarService,
  }) : _projectFacade = projectFacade,
       _snackBarService = snackBarService,
       super(const ProjectBlocState()) {
    on<ProjectBlocEvent>(_onEvent);

    add(const ProjectBlocEvent.watchProjects());
  }

  final ProjectFacade _projectFacade;
  final SnackBarService _snackBarService;

  Future<void> _onEvent(
    ProjectBlocEvent event,
    Emitter<ProjectBlocState> emit,
  ) async {
    await event.map(
      watchProjects: (e) => _onWatchProjects(e, emit),
      changeSelection: (e) => _onChangeSelection(e, emit),
      createProject: (e) => _onCreateProject(e, emit),
      updateProject: (e) => _onUpdateProject(e, emit),
      deleteProject: (e) => _onDeleteProject(e, emit),
    );
  }

  Future<void> _onWatchProjects(
    _WatchProjectsEvent event,
    Emitter<ProjectBlocState> emit,
  ) async {
    emit(state.copyWith(status: ProjectBlocStatus.loading));

    final result = await _projectFacade.getAllProjectsUsecase(NoParams());

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to load projects.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(const ProjectBlocEvent.watchProjects());
          },
        );
        emit(state.copyWith(status: ProjectBlocStatus.error));
      case Success(:final value):
        await emit.forEach(
          value,
          onData: (projects) {
            return state.copyWith(
              allProjects: projects,
              status: ProjectBlocStatus.loaded,
            );
          },
          onError: (error, stackTrace) {
            LoggerService.logError(
              'Error in projects stream',
              error,
              stackTrace,
            );
            return state.copyWith(status: ProjectBlocStatus.error);
          },
        );
    }
  }

  Future<void> _onChangeSelection(
    _ChangeSelectionEvent event,
    Emitter<ProjectBlocState> emit,
  ) async {
    emit(state.copyWith(selection: event.selection));
  }

  Future<void> _onCreateProject(
    _CreateProjectEvent event,
    Emitter<ProjectBlocState> emit,
  ) async {
    final result = await _projectFacade.createProjectUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to create project. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(ProjectBlocEvent.createProject(event.dto));
          },
        );
      case Success(:final value):
        _snackBarService.showSnackBar(
          message: 'Project created successfully.',
          type: SnackBarType.success,
        );
        emit(
          state.copyWith(selection: ProjectSelection.custom(value)),
        );
    }
  }

  Future<void> _onUpdateProject(
    _UpdateProjectEvent event,
    Emitter<ProjectBlocState> emit,
  ) async {
    final result = await _projectFacade.updateProjectUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to update project. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(ProjectBlocEvent.updateProject(event.dto));
          },
        );
      case Success():
        _snackBarService.showSnackBar(
          message: 'Project updated successfully.',
          type: SnackBarType.success,
        );
    }
  }

  Future<void> _onDeleteProject(
    _DeleteProjectEvent event,
    Emitter<ProjectBlocState> emit,
  ) async {
    final result = await _projectFacade.deleteProjectUsecase(event.dto);

    switch (result) {
      case Failure():
        _snackBarService.showSnackBar(
          message: 'Failed to delete project. Please try again.',
          type: SnackBarType.error,
          tryAgainCallback: () {
            if (isClosed) return;
            add(ProjectBlocEvent.deleteProject(event.dto));
          },
        );
      case Success():
        // drop the selection if it pointed at the deleted project
        final currentSelection = state.selection;
        if (currentSelection is CustomProject &&
            currentSelection.project.id == event.dto.project.id) {
          emit(state.copyWith(selection: const ProjectSelection.all()));
        }

        final message = event.dto.deletionMode == ProjectDeletionMode.deleteAll
            ? 'Project and all items deleted.'
            : 'Project deleted. Items moved to Personal.';

        _snackBarService.showSnackBar(
          message: message,
          type: SnackBarType.success,
        );
    }
  }
}
