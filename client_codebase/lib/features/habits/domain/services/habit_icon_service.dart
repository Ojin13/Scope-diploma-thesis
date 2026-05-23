import 'package:flutter/material.dart';
import 'package:scope/features/habits/domain/models/habit_icon.dart';

class HabitIconService {
  static const HabitIconKey fallbackIcon = HabitIconKey.star;

  static List<HabitIconKey> get defaultIcons => HabitIconKey.values;

  static HabitIconKey getIconByCode(String code) {
    return HabitIconKey.values.asNameMap()[code] ?? fallbackIcon;
  }

  static IconData getIconData(HabitIconKey key) {
    return habitIconMap[key]!;
  }

  static String getIconName(HabitIconKey key) {
    return habitIconNames[key]!;
  }
}
