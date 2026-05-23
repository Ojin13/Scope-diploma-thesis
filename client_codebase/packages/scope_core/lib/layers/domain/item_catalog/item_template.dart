import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

// Reusable blueprint for generating ItemInstances at any level. Stats are
// computed at runtime by the budget calculator from statWeights, a target
// level, and rarity.
class ItemTemplate {
  const ItemTemplate({
    required this.templateId,
    required this.name,
    required this.description,
    required this.itemType,
    required this.statWeights,
    required this.imagePath,
    this.classAffinity,
  });

  final String templateId;

  final String name;

  final String description;

  final ItemType itemType;

  // Keys are GameStatKey names. Values must sum to 1. Any stat is valid in
  // any slot.
  final Map<String, double> statWeights;

  // Follows lib/app/assets/images/items/{templateId}.png.
  final String imagePath;

  // Null for shared items (helmet, gloves, shoes, ring, necklace, belt).
  // Used for loot filtering and thematic grouping only, does not affect
  // budget calculation.
  final AvatarClass? classAffinity;
}
