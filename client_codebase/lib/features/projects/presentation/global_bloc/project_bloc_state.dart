part of 'project_bloc.dart';

enum ProjectBlocStatus { loading, loaded, error }

@freezed
sealed class ProjectBlocState with _$ProjectBlocState {
  const factory ProjectBlocState({
    // custom projects only, Personal is virtual
    @Default([]) List<Project> allProjects,
    @Default(ProjectSelection.all()) ProjectSelection selection,
    @Default(ProjectBlocStatus.loading) ProjectBlocStatus status,
  }) = _ProjectBlocState;
}
