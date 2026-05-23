import 'package:flutter/material.dart';

// Real-life stats gained or lost through habit completions.
enum RealLifeStatType {
  strength(
    icon: Icons.fitness_center,
    displayName: 'Strength',
    shortName: 'STR',
    description: 'Fitness, exercise, physical challenges',
    combatEffect: 'Attack Power',
  ),
  intelligence(
    icon: Icons.school,
    displayName: 'Intelligence',
    shortName: 'INT',
    description: 'Learning, reading, skill development',
    combatEffect: 'Magic Power',
  ),
  social(
    icon: Icons.people,
    displayName: 'Social',
    shortName: 'SOC',
    description: 'Relationships, communication, networking',
  ),
  vitality(
    icon: Icons.health_and_safety,
    displayName: 'Vitality',
    shortName: 'VIT',
    description: 'Health, nutrition, sleep, wellness',
    combatEffect: 'Max HP',
  ),
  clarity(
    icon: Icons.self_improvement,
    displayName: 'Clarity',
    shortName: 'CLA',
    description: 'Mindfulness, focus, mental well-being',
    combatEffect: 'Magic Defense',
  ),
  charisma(
    icon: Icons.record_voice_over,
    displayName: 'Charisma',
    shortName: 'CHA',
    description: 'Leadership, influence, persuasion',
  ),
  willpower(
    icon: Icons.psychology,
    displayName: 'Willpower',
    shortName: 'WIL',
    description: 'Discipline, self-control, perseverance',
  );

  const RealLifeStatType({
    required this.icon,
    required this.displayName,
    required this.shortName,
    required this.description,
    this.combatEffect,
  });

  final IconData icon;
  final String displayName;
  final String shortName;
  final String description;
  final String? combatEffect;

  bool get hasCombatEffect => combatEffect != null;
}
