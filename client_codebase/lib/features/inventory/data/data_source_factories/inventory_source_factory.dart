import 'package:scope/features/inventory/data/mappers/inventory_mapper.dart';
import 'package:scope/features/inventory/domain/models/inventory_entry.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/inventory_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/inventory_entries_table.dart';

class InventorySourceFactory {
  static String dataSourceKey = 'inventory';

  static LocalDbDataSource<InventoryEntry, InventoryEntriesTableData>
  createSource(
    InventoryDao inventoryDao,
  ) {
    return LocalDbDataSource<InventoryEntry, InventoryEntriesTableData>(
      localSourceDao:
          inventoryDao
              as BaseDao<InventoryEntriesTable, InventoryEntriesTableData>,
      toEntity: InventoryMapper.toEntity,
      toDomain: InventoryMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'inventory',
    );
  }
}
