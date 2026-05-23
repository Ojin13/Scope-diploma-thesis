import 'package:scope/features/battle/domain/models/battle_outcome.dart';

class BattleRewardsDto {
  const BattleRewardsDto({
    required this.outcome,
    required this.dungeonId,
  });

  final BattleOutcome outcome;

  final String dungeonId;
}
