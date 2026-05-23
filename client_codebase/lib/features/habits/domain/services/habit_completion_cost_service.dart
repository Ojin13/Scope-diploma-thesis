import 'package:scope_core/extensions/date_time_extensions.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_rarity.dart';
import 'package:scope_core/layers/data/local/tables/inventory/item_type.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';
import 'package:scope_core/utils/mockable_date.dart';

class HabitCompletionCostService {
  // cost is 10 percent of a common weapon at the avatar level times days in the past
  // rounded up to the nearest 10 with a 10g floor, returns 0 for today or future
  static int calculateCost(DateTime selectedDate, int avatarLevel) {
    final today = MockableDate.localNow().getStartOfDay();
    final selectedDay = selectedDate.getStartOfDay();

    if (!selectedDay.isBefore(today)) {
      return 0;
    }

    final daysInPast = today.difference(selectedDay).inDays;

    final commonPrice = ItemBudgetCalculator.computePrice(
      level: avatarLevel,
      itemType: ItemType.weapon,
      rarity: ItemRarity.common,
    );
    final rawCost = (commonPrice * 0.10 * daysInPast).ceil();
    final rounded = ((rawCost + 9) ~/ 10) * 10;
    return rounded < 10 ? 10 : rounded;
  }
}
