import 'package:scope/features/inventory/domain/models/game_stat_key.dart';
import 'package:scope/features/inventory/domain/models/item_instance.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';

class InventoryItemViewData {
  const InventoryItemViewData({
    required this.itemId,
    required this.updatedAtUtc,
    required this.instance,
  });

  final String itemId;
  final DateTime updatedAtUtc;
  final ItemInstance? instance;

  bool get hasInstance => instance != null;

  String get name => instance?.name ?? 'Unknown item';

  String get description =>
      instance?.description ?? 'Item instance not available.';

  String get imagePath => instance?.imagePath ?? '';

  String? get imageUrl => instance?.imageUrl;

  ItemType? get itemType => instance?.itemType;

  ItemRarity? get rarity => instance?.rarity;

  int? get itemLevel => instance?.itemLevel;

  Map<GameStatKey, int> get totalStats => instance?.totalStats ?? const {};

  Map<GameStatKey, int> get baseStats => instance?.baseStats ?? const {};

  Map<GameStatKey, int> get bonusStats => instance?.bonusStats ?? const {};

  int get buyPrice => instance?.buyPrice ?? 0;

  int get sellPrice => instance?.sellPrice ?? 0;
}
