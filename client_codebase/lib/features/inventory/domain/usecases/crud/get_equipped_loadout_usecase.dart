import 'package:injectable/injectable.dart';
import 'package:scope/features/inventory/domain/models/equipped_item.dart';
import 'package:scope/features/inventory/domain/repository/equipment_repository.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

@injectable
class GetEquippedLoadoutUseCase
    implements UseCase<Stream<List<EquippedItem>>, NoParams> {
  GetEquippedLoadoutUseCase(this._equipmentRepository);

  final EquipmentRepository _equipmentRepository;

  @override
  Future<Result<Stream<List<EquippedItem>>>> call(NoParams params) async {
    try {
      return _equipmentRepository.getHydratedStream();
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to fetch equipped loadout stream';
      LoggerService.logError(msg, e, stackTrace);
      return const Failure(msg);
    }
  }
}
