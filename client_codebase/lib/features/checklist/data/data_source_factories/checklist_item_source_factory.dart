import 'package:scope/features/checklist/data/mappers/checklist_item_mapper.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/checklist/checklist_item_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_items_table.dart';

class ChecklistItemSourceFactory {
  static String dataSourceKey = 'checklist_item';

  static LocalDbDataSource<ChecklistItem, ChecklistItemsTableData> createSource(
    ChecklistItemDao checklistItemDao,
  ) {
    return LocalDbDataSource<ChecklistItem, ChecklistItemsTableData>(
      localSourceDao:
          checklistItemDao
              as BaseDao<ChecklistItemsTable, ChecklistItemsTableData>,
      toEntity: ChecklistItemMapper.toEntity,
      toDomain: ChecklistItemMapper.toDomain,
      // not sensitive, no encryption
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'checklist_item',
    );
  }
}
