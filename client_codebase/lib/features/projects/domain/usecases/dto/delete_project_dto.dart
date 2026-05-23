import 'package:scope/features/projects/domain/models/project.dart';

enum ProjectDeletionMode {
  deleteAll,
  moveToPersonal,
}

class DeleteProjectDto {
  DeleteProjectDto({
    required this.project,
    this.deletionMode = ProjectDeletionMode.moveToPersonal,
  });

  final Project project;
  final ProjectDeletionMode deletionMode;
}
