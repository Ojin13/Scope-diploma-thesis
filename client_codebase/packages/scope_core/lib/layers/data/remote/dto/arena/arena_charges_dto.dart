import 'package:freezed_annotation/freezed_annotation.dart';

part 'arena_charges_dto.freezed.dart';
part 'arena_charges_dto.g.dart';

// Today's arena charges, computed server-side from the gold ledger,
// journal entries, and arena fights.
@freezed
abstract class ArenaChargesDto with _$ArenaChargesDto {
  const factory ArenaChargesDto({
    required int free,
    required int purchased,
    required int used,
    required int available,
    required bool hasJournalEntryToday,
  }) = _ArenaChargesDto;

  factory ArenaChargesDto.fromJson(Map<String, Object?> json) =>
      _$ArenaChargesDtoFromJson(json);
}
