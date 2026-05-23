import 'package:flutter/material.dart';
import 'package:scope/features/habits/domain/models/habit.dart';
import 'package:scope/features/habits/domain/models/premade_habit.dart';
import 'package:scope_core/layers/domain/models/users/real_life_stat_type.dart';
import 'package:scope_design/scope_design.dart';

class HabitStatsSection extends StatelessWidget {
  const HabitStatsSection._({
    required this.statStrength,
    required this.statIntelligence,
    required this.statSocial,
    required this.statVitality,
    required this.statClarity,
    required this.statCharisma,
    required this.statWillpower,
  });

  factory HabitStatsSection.fromPremadeHabit(PremadeHabit premadeHabit) {
    return HabitStatsSection._(
      statStrength: premadeHabit.statStrength,
      statIntelligence: premadeHabit.statIntelligence,
      statSocial: premadeHabit.statSocial,
      statVitality: premadeHabit.statVitality,
      statClarity: premadeHabit.statClarity,
      statCharisma: premadeHabit.statCharisma,
      statWillpower: premadeHabit.statWillpower,
    );
  }

  factory HabitStatsSection.fromHabit(Habit habit) {
    return HabitStatsSection._(
      statStrength: habit.statStrength,
      statIntelligence: habit.statIntelligence,
      statSocial: habit.statSocial,
      statVitality: habit.statVitality,
      statClarity: habit.statClarity,
      statCharisma: habit.statCharisma,
      statWillpower: habit.statWillpower,
    );
  }

  final int? statStrength;
  final int? statIntelligence;
  final int? statSocial;
  final int? statVitality;
  final int? statClarity;
  final int? statCharisma;
  final int? statWillpower;

  @override
  Widget build(BuildContext context) {
    final statValues = {
      RealLifeStatType.strength: statStrength,
      RealLifeStatType.intelligence: statIntelligence,
      RealLifeStatType.social: statSocial,
      RealLifeStatType.vitality: statVitality,
      RealLifeStatType.clarity: statClarity,
      RealLifeStatType.charisma: statCharisma,
      RealLifeStatType.willpower: statWillpower,
    };

    final stats = <StatEntry>[
      for (final entry in statValues.entries)
        if (entry.value != null && entry.value != 0)
          StatEntry(
            icon: entry.key.icon,
            label: entry.key.displayName,
            value: entry.value!,
          ),
    ];

    return StatsSummarySection(
      title: 'Stats on habit completion:',
      stats: stats,
    );
  }
}
