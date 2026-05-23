import 'package:freezed_annotation/freezed_annotation.dart';

part 'real_life_stats.freezed.dart';

@freezed
abstract class RealLifeStats with _$RealLifeStats {
  factory RealLifeStats({
    required int strength,
    required int intelligence,
    required int social,
    required int vitality,
    required int clarity,
    required int charisma,
    required int willpower,
  }) = _RealLifeStats;
  RealLifeStats._();

  factory RealLifeStats.empty() {
    return RealLifeStats(
      strength: 50,
      intelligence: 50,
      social: 50,
      vitality: 50,
      clarity: 50,
      charisma: 50,
      willpower: 50,
    );
  }
}
