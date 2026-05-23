import 'package:scope/features/battle/domain/models/battle_unit.dart';

class BattleDamageInfo {
  const BattleDamageInfo({
    required this.damage,
    required this.isCritical,
    required this.wasDodged,
    this.wasParried = false,
    this.isHeal = false,
    this.isSkipped = false,
    this.isPurified = false,
    this.isResource = false,
    this.targetSide,
  });

  final int damage;
  final bool isCritical;
  final bool wasDodged;
  final bool wasParried;
  final bool isHeal;
  final bool isSkipped;
  final bool isPurified;
  final bool isResource;
  final BattleUnitSide? targetSide;
}
