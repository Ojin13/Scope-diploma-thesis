import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/projects/project_table.dart';

part 'project_dao.g.dart';

@DriftAccessor(tables: [ProjectsTable])
@lazySingleton
class ProjectDao extends BaseDao<ProjectsTable, ProjectsTableData>
    with _$ProjectDaoMixin {
  ProjectDao(AppDatabase db) : super(db, db.projectsTable);
}
