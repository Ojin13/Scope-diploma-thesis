import 'package:scope/app/di/injectable.dart';
import 'package:scope/features/projects/data/mappers/project_mapper.dart';
import 'package:scope/features/projects/domain/models/project.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/projects/project_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/projects/project_table.dart';
import 'package:scope_core/services/encryption_service.dart';

class ProjectSourceFactory {
  static String dataSourceKey = 'project';

  static LocalDbDataSource<Project, ProjectsTableData> createSource(
    ProjectDao projectDao,
  ) {
    return LocalDbDataSource<Project, ProjectsTableData>(
      localSourceDao: projectDao as BaseDao<ProjectsTable, ProjectsTableData>,
      toEntity: ProjectMapper.toEntity,
      toDomain: ProjectMapper.toDomain,
      decryptFunction: getIt<EncryptionService>().decrypt,
      encryptFunction: getIt<EncryptionService>().encrypt,
      entityName: dataSourceKey,
    );
  }
}
