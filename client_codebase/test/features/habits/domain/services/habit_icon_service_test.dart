import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';
import 'package:scope/features/habits/domain/services/habit_icon_service.dart';

void main() {
  group('HabitIconService', () {
    group('getIconByCode', () {
      test('returns correct icon for existing code', () {
        final icon = HabitIconService.getIconByCode('star');

        expect(icon, HabitIconKey.star);
      });

      test('returns fallbackIcon for non-existent code', () {
        final icon = HabitIconService.getIconByCode('nonexistent');

        expect(icon, HabitIconService.fallbackIcon);
      });

      test('returns fallbackIcon for empty string', () {
        final icon = HabitIconService.getIconByCode('');

        expect(icon, HabitIconService.fallbackIcon);
      });
    });

    group('getIconData', () {
      test('returns IconData for a valid key', () {
        final iconData = HabitIconService.getIconData(HabitIconKey.water);

        expect(iconData, Icons.water_drop);
      });
    });

    group('getIconName', () {
      test('returns display name for a valid key', () {
        final name = HabitIconService.getIconName(HabitIconKey.water);

        expect(name, 'Water');
      });
    });

    group('defaultIcons', () {
      test('contains all enum values', () {
        expect(
          HabitIconService.defaultIcons.length,
          HabitIconKey.values.length,
        );
      });
    });

    group('habitIconMap', () {
      test('has an entry for every HabitIconKey', () {
        for (final key in HabitIconKey.values) {
          expect(
            habitIconMap.containsKey(key),
            isTrue,
            reason: 'Missing IconData for $key',
          );
        }
      });
    });

    group('habitIconNames', () {
      test('has a name for every HabitIconKey', () {
        for (final key in HabitIconKey.values) {
          expect(
            habitIconNames.containsKey(key),
            isTrue,
            reason: 'Missing name for $key',
          );
        }
      });
    });

    group('habitIconCategories', () {
      test('has a category for every HabitIconKey', () {
        for (final key in HabitIconKey.values) {
          expect(
            habitIconCategories.containsKey(key),
            isTrue,
            reason: 'Missing category for $key',
          );
        }
      });
    });

    group('habitIconCategoryNames', () {
      test('has a display name for every HabitIconCategory', () {
        for (final category in HabitIconCategory.values) {
          expect(
            habitIconCategoryNames.containsKey(category),
            isTrue,
            reason: 'Missing display name for $category',
          );
        }
      });
    });
  });
}
