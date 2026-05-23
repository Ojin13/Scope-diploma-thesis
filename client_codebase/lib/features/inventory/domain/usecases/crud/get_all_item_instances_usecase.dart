import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope/features/inventory/domain/repository/item_instance_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetAllItemInstancesUseCase
    implements UseCase<Stream<List<ItemInstance>>, NoParams> {
  GetAllItemInstancesUseCase(this._itemInstanceRepository);

  final ItemInstanceRepository _itemInstanceRepository;

  @override
  Future<Result<Stream<List<ItemInstance>>>> call(NoParams params) async {
    try {
      return _itemInstanceRepository.getStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch item instances';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
