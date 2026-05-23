import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/goals/domain/models/goal.dart';
import 'package:scope/features/projects/domain/models/project.dart';

part 'project_selection.freezed.dart';

@freezed
sealed class ProjectSelection with _$ProjectSelection {
  const factory ProjectSelection.all() = AllProjects;

  // projectId is null for the Personal bucket
  const factory ProjectSelection.personal() = PersonalProject;

  const factory ProjectSelection.custom(Project project) = CustomProject;

  const factory ProjectSelection.goal(Goal goal) = GoalSelection;
}
