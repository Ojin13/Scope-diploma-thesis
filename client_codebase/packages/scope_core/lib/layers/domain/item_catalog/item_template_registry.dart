import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/item_catalog/item_template.dart';
import 'package:scope_core/layers/domain/item_catalog/templates/item_templates.dart';

abstract class ItemTemplateRegistry {
  static const List<ItemTemplate> all = allItemTemplates;

  static final Map<String, ItemTemplate> _byId = {
    for (final t in all) t.templateId: t,
  };

  static ItemTemplate? getById(String templateId) => _byId[templateId];

  static List<ItemTemplate> bySlot(ItemType slot) =>
      all.where((t) => t.itemType == slot).toList();

  // Null avatarClass returns templates with no class affinity (shared items).
  static List<ItemTemplate> byClass(AvatarClass? avatarClass) =>
      all.where((t) => t.classAffinity == avatarClass).toList();
}
