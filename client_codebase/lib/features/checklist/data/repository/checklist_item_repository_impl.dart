import 'package:injectable/injectable.dart';
import 'package:scope/features/checklist/data/data_source_factories/checklist_item_source_factory.dart';
import 'package:scope/features/checklist/data/mappers/checklist_item_mapper.dart';
import 'package:scope/features/checklist/domain/models/checklist_item.dart';
import 'package:scope/features/checklist/domain/repository/checklist_item_repository.dart';
import 'package:scope_core/layers/data/local/daos/checklist/checklist_item_dao.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/local/tables/checklist/checklist_item_type.dart';
import 'package:scope_core/layers/data/repository/multi_source_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

@LazySingleton(as: ChecklistItemRepository)
class ChecklistItemRepositoryImpl
    extends MultiSourceRepository<ChecklistItem, ChecklistItemsTableData>
    implements ChecklistItemRepository {
  ChecklistItemRepositoryImpl(this._checklistItemDao)
    : super(
        localDbDataSource: ChecklistItemSourceFactory.createSource(
          _checklistItemDao,
        ),
      );

  final ChecklistItemDao _checklistItemDao;

  @override
  Future<Result<bool>> markComplete(ChecklistItemType itemType) async {
    try {
      final entity = await _checklistItemDao.getByItemTypeSync(itemType);

      if (entity == null) {
        LoggerService.logWarning(
          'Checklist item not found for type: ${itemType.name}',
        );
        return const Failure('Checklist item not found');
      }

      if (entity.isCompleted) {
        return const Success(false);
      }

      final updated = entity.toDomain().copyWith(
        isCompleted: true,
        completedAtUtc: MockableDate.utcNow(),
      );
      final updateResult = await update(updated);
      if (updateResult is Failure) {
        return const Failure('Failed to mark checklist item complete');
      }

      return const Success(true);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to mark checklist item complete';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<ChecklistItem?>> getByType(
    ChecklistItemType itemType,
  ) async {
    try {
      final entity = await _checklistItemDao.getByItemTypeSync(itemType);

      if (entity == null) {
        return const Success(null);
      }

      return Success(entity.toDomain());
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to get checklist item by type';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }

  @override
  Future<Result<void>> seed(ChecklistItem item) async {
    try {
      await _checklistItemDao.insertEntity(
        item.toEntity(needsSync: false),
        isDeleted: false,
        needsSync: false,
      );
      return const Success(null);
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to seed checklist item';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
