import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/projects/project_dto.dart';
import 'package:scope_core/services/current_user_service.dart';

class ProjectMapper {
  static Future<Project> toDomain(
    ProjectsTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<ProjectsTableData> toEntity(
    Project domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static Future<ProjectDto> toDto(
    Project project, {
    required Future<String> Function(String) encryptFunction,
  }) async {
    return ProjectDto(
      id: project.id,
      name: await encryptFunction(project.name),
      description: await encryptFunction(project.description),
      createdAt: project.createdAt.toUtc(),
      updatedAt: project.updatedAtUtc.toUtc(),
      isDeleted: project.isDeleted,
    );
  }

  static Future<Project> fromDto(
    ProjectDto dto, {
    required Future<String> Function(String) decryptFunction,
  }) async {
    return Project(
      id: dto.id,
      name: await decryptFunction(dto.name),
      description: await decryptFunction(dto.description),
      createdAt: dto.createdAt.toLocal(),
      updatedAtUtc: dto.updatedAt.toUtc(),
      isDeleted: dto.isDeleted,
    );
  }
}

extension ProjectsTableDataX on ProjectsTableData {
  Future<Project> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return Project(
      id: id,
      name: await decryptFunction(name),
      description: await decryptFunction(description),
      isDeleted: isDeleted,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
    );
  }
}

extension ProjectX on Project {
  Future<ProjectsTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = true,
  }) async {
    return ProjectsTableData(
      id: id,
      userId: CurrentUserService.getCurrentUserOrThrow().uid,
      name: await encryptFunction(name),
      description: await encryptFunction(description),
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      isDeleted: isDeleted,
      needsSync: needsSync,
    );
  }
}
