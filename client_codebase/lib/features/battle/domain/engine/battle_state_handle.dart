import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/battle_unit.dart';

class BattleStateHandle {
  BattleStateHandle({
    required BattleUnit Function(String id) getUnit,
    required void Function(BattleUnit unit) updateUnit,
    required BattleState Function() getState,
  }) : _getUnit = getUnit,
       _updateUnit = updateUnit,
       _getState = getState;

  final BattleUnit Function(String id) _getUnit;
  final void Function(BattleUnit unit) _updateUnit;
  final BattleState Function() _getState;

  BattleUnit unit(String id) => _getUnit(id);

  void updateUnit(BattleUnit unit) => _updateUnit(unit);

  BattleState get state => _getState();
}
