import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';

// in-memory holder for the matched opponent before navigating to battle.
// route restoration loses it, the page shows an error in that case.
@lazySingleton
class ArenaOpponentHolder {
  UserEquipmentProfile? _opponent;

  UserEquipmentProfile? get opponent => _opponent;

  set opponent(UserEquipmentProfile profile) {
    _opponent = profile;
  }

  void clear() {
    _opponent = null;
  }
}
