import 'package:scope/features/arena/domain/models/arena_opponent_profile.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope_core/utils/result.dart';

abstract class ArenaRepository {
  Future<Result<UserEquipmentProfile>> matchmake();

  Future<Result<Map<String, ArenaOpponentProfile>>> getBatchOpponentProfiles(
    List<String> userIds,
  );
}
