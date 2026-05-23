import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'arena_fight_history_entry.freezed.dart';

@freezed
abstract class ArenaFightHistoryEntry with _$ArenaFightHistoryEntry {
  const factory ArenaFightHistoryEntry({
    required String fightId,
    required String opponentId,
    required String opponentName,
    required bool isVictory,
    required int numberOfTurns,
    required DateTime fightDate,
    AvatarClass? opponentAvatarClass,
    String? opponentProfilePictureFilename,
    @Default(0) int opponentExpAmount,
  }) = _ArenaFightHistoryEntry;
}
