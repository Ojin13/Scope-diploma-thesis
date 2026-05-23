import 'package:scope/features/inventory/domain/models/item_instance.dart';

// Rewards earned from a battle victory (adventure quest or dungeon). goldEarned is the gold
// granted to the player. droppedItem is the equipment item that dropped (null if no drop).
class BattleRewards {
  const BattleRewards({required this.goldEarned, this.droppedItem});

  static const empty = BattleRewards(goldEarned: 0);

  final int goldEarned;
  final ItemInstance? droppedItem;
}
