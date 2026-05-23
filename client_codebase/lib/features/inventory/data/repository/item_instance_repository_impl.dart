import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/data/data_source_factories/item_instance_source_factory.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope_core/layers/data/local/daos/inventory/item_instances_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';

@LazySingleton(as: ItemInstanceRepository)
class ItemInstanceRepositoryImpl
    extends MultiSourceRepository<ItemInstance, ItemInstancesTableData>
    implements ItemInstanceRepository {
  ItemInstanceRepositoryImpl(ItemInstancesDao itemsDao)
    : super(
        localDbDataSource: ItemInstanceSourceFactory.createSource(itemsDao),
      );
}
