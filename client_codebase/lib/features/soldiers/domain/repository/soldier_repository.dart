import 'package:scope/features/soldiers/domain/models/soldier.dart';
import 'package:scope_core/scope_core.dart';

abstract class SoldierRepository extends BaseRepository<Soldier> {
  Future<Result<void>> deleteByHabitId(String habitId);
}
