import 'package:scope/features/inventory/data/mappers/item_instance_mapper.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/daos/base_dao.dart';
import 'package:scope_core/layers/data/local/daos/inventory/item_instances_dao.dart';
import 'package:scope_core/layers/data/local/data_sources/local_db_data_source.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_instances_table.dart';

class ItemInstanceSourceFactory {
  static String dataSourceKey = 'item_instance';

  static LocalDbDataSource<ItemInstance, ItemInstancesTableData> createSource(
    ItemInstancesDao itemsDao,
  ) {
    return LocalDbDataSource<ItemInstance, ItemInstancesTableData>(
      localSourceDao:
          itemsDao as BaseDao<ItemInstancesTable, ItemInstancesTableData>,
      toEntity: ItemInstanceMapper.toEntity,
      toDomain: ItemInstanceMapper.toDomain,
      decryptFunction: (value) async => value,
      encryptFunction: (value) async => value,
      entityName: 'item_instance',
    );
  }
}
