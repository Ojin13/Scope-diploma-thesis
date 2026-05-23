import 'package:freezed_annotation/freezed_annotation.dart';

part 'real_life_stats_updated_event_payload.g.dart';
part 'real_life_stats_updated_event_payload.freezed.dart';

@freezed
abstract class RealLifeStatsUpdatedEventPayload
    with _$RealLifeStatsUpdatedEventPayload {
  factory RealLifeStatsUpdatedEventPayload({
    required int realLifeStrength,
    required int realLifeIntelligence,
    required int realLifeSocial,
    required int realLifeVitality,
    required int realLifeClarity,
    required int realLifeCharisma,
    required int realLifeWillpower,
  }) = _RealLifeStatsUpdatedEventPayload;

  factory RealLifeStatsUpdatedEventPayload.fromJson(
    Map<String, dynamic> json,
  ) => _$RealLifeStatsUpdatedEventPayloadFromJson(json);
}
