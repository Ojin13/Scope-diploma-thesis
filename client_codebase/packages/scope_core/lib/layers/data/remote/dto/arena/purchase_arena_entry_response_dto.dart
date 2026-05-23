import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/remote/dto/arena/arena_charges_dto.dart';

part 'purchase_arena_entry_response_dto.freezed.dart';
part 'purchase_arena_entry_response_dto.g.dart';

@freezed
abstract class PurchaseArenaEntryResponseDto
    with _$PurchaseArenaEntryResponseDto {
  const factory PurchaseArenaEntryResponseDto({
    required int goldAmount,
    required int silverAmount,
    required ArenaChargesDto charges,
  }) = _PurchaseArenaEntryResponseDto;

  factory PurchaseArenaEntryResponseDto.fromJson(Map<String, Object?> json) =>
      _$PurchaseArenaEntryResponseDtoFromJson(json);
}
