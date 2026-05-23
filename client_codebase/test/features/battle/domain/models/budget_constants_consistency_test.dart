import 'package:flutter_test/flutter_test.dart';
import 'package:scope_core/layers/domain/item_catalog/item_budget_calculator.dart';

void main() {
  group('Budget calculator constants consistency', () {
    test('armor and magic defense targets are within valid ranges', () {
      expect(
        ItemBudgetCalculator.armorTargetBase,
        lessThanOrEqualTo(ItemBudgetCalculator.armorTargetMax),
        reason: 'armorTargetBase should not exceed armorTargetMax',
      );
      expect(
        ItemBudgetCalculator.magicDefTargetBase,
        lessThanOrEqualTo(ItemBudgetCalculator.magicDefTargetMax),
        reason: 'magicDefTargetBase should not exceed magicDefTargetMax',
      );
    });
  });
}
