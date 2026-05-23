import 'package:scope/features/battle/domain/models/battle_event.dart';
import 'package:scope/features/battle/domain/models/battle_outcome.dart';
import 'package:scope/features/battle/domain/models/battle_state.dart';
import 'package:scope/features/battle/domain/models/timeline_entry.dart';

// Result of processing a single turn (or phase transition). Returned by the engine to the
// Bloc. Contains the updated state and an ordered list of events for animation sequencing.
class TurnResult {
  const TurnResult({
    required this.newState,
    required this.events,
    required this.battleEnded,
    required this.timelinePreview,
    this.outcome,
  });

  final BattleState newState;

  final List<BattleEvent> events;

  final bool battleEnded;

  // Timeline preview: the next upcoming turns in tick order.
  final List<TimelineEntry> timelinePreview;

  final BattleOutcome? outcome;
}
