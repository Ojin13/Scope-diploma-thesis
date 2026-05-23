import 'package:scope/features/inventory/data/mappers/equipped_item_mapper.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/equipped_item_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/equipped_items_table.dart';

class EquippedItemSourceFactory {
  static String dataSourceKey = 'equipped_item';

  static LocalDbDataSource<EquippedItem, EquippedItemsTableData> createSource(
    EquippedItemDao equippedItemDao,
  ) {
    return LocalDbDataSource<EquippedItem, EquippedItemsTableData>(
      localSourceDao:
          equippedItemDao
              as BaseDao<EquippedItemsTable, EquippedItemsTableData>,
      toEntity: EquippedItemMapper.toEntity,
      toDomain: EquippedItemMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'equipped_item',
    );
  }
}
