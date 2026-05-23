import 'package:freezed_annotation/freezed_annotation.dart';

part 'purchase_arena_entry_request_dto.freezed.dart';
part 'purchase_arena_entry_request_dto.g.dart';

@freezed
abstract class PurchaseArenaEntryRequestDto
    with _$PurchaseArenaEntryRequestDto {
  const factory PurchaseArenaEntryRequestDto({
    required String idempotencyKey,
    required int cost,
  }) = _PurchaseArenaEntryRequestDto;

  factory PurchaseArenaEntryRequestDto.fromJson(Map<String, Object?> json) =>
      _$PurchaseArenaEntryRequestDtoFromJson(json);
}
