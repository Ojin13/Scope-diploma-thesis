import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope/features/leaderboard/domain/repository/leaderboard_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/result.dart';

@injectable
class GetUserEquipmentUseCase {
  GetUserEquipmentUseCase(this._repository);

  final LeaderboardRepository _repository;

  Future<Result<UserEquipmentProfile>> call(String userId) async {
    try {
      return await _repository.getUserEquipment(userId);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'Failed to fetch user equipment (userId: $userId)',
        e,
        stackTrace,
      );
      return const Failure('Failed to fetch user equipment');
    }
  }
}
