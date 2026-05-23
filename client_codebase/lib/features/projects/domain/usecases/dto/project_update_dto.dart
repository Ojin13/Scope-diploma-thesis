import 'package:scope/features/projects/domain/models/project.dart';

class ProjectUpdateDto {
  ProjectUpdateDto({
    required this.project,
    this.name,
    this.description,
  });

  final Project project;
  final String? name;
  final String? description;
}
