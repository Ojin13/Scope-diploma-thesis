import 'package:scope_core/layers/data/local/tables/soldiers/soldier_class_type.dart';

enum HabitCategoryType {
  // Good habits.
  fitness,
  social,
  mindfulness,
  learning,
  finance,
  work,
  nutrition,
  health,
  other,

  // Demons: seven deadly sins plus a catch-all.
  wrath,
  pride,
  sloth,
  lust,
  gluttony,
  envy,
  greed,
  otherDemon,
}

extension HabitCategoryTypeSoldierClassX on HabitCategoryType {
  SoldierClassType get soldierClass => switch (this) {
    HabitCategoryType.fitness => SoldierClassType.knight,
    HabitCategoryType.social => SoldierClassType.bard,
    HabitCategoryType.mindfulness => SoldierClassType.mage,
    HabitCategoryType.learning => SoldierClassType.mage,
    HabitCategoryType.finance => SoldierClassType.mage,
    HabitCategoryType.work => SoldierClassType.knight,
    HabitCategoryType.nutrition => SoldierClassType.healer,
    HabitCategoryType.health => SoldierClassType.healer,
    HabitCategoryType.other => SoldierClassType.knight,
    HabitCategoryType.wrath => SoldierClassType.knight,
    HabitCategoryType.pride => SoldierClassType.knight,
    HabitCategoryType.sloth => SoldierClassType.mage,
    HabitCategoryType.lust => SoldierClassType.mage,
    HabitCategoryType.gluttony => SoldierClassType.healer,
    HabitCategoryType.envy => SoldierClassType.bard,
    HabitCategoryType.greed => SoldierClassType.knight,
    HabitCategoryType.otherDemon => SoldierClassType.knight,
  };
}

extension HabitCategoryTypeClassificationX on HabitCategoryType {
  bool get isDemonCategory => switch (this) {
    HabitCategoryType.wrath ||
    HabitCategoryType.pride ||
    HabitCategoryType.sloth ||
    HabitCategoryType.lust ||
    HabitCategoryType.gluttony ||
    HabitCategoryType.envy ||
    HabitCategoryType.greed ||
    HabitCategoryType.otherDemon => true,
    _ => false,
  };

  bool get isGoodHabitCategory => !isDemonCategory;

  static List<HabitCategoryType> get goodHabitCategories =>
      HabitCategoryType.values.where((c) => !c.isDemonCategory).toList();

  static List<HabitCategoryType> get demonCategories =>
      HabitCategoryType.values.where((c) => c.isDemonCategory).toList();
}
