import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/remote/dto/whats_new/whats_new_item_dto.dart';

part 'whats_new_response_dto.freezed.dart';
part 'whats_new_response_dto.g.dart';

@freezed
abstract class WhatsNewResponseDto with _$WhatsNewResponseDto {
  const factory WhatsNewResponseDto({
    required List<WhatsNewItemDto> items,
  }) = _WhatsNewResponseDto;

  factory WhatsNewResponseDto.fromJson(Map<String, Object?> json) =>
      _$WhatsNewResponseDtoFromJson(json);
}
