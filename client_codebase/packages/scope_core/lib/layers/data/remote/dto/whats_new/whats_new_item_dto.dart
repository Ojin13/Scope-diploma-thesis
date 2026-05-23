import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/remote/dto/whats_new/whats_new_type.dart';

part 'whats_new_item_dto.freezed.dart';
part 'whats_new_item_dto.g.dart';

@freezed
abstract class WhatsNewItemDto with _$WhatsNewItemDto {
  const factory WhatsNewItemDto({
    required String id,
    required String title,
    required String body,
    required DateTime publishedAt,
    required WhatsNewType type,
  }) = _WhatsNewItemDto;

  factory WhatsNewItemDto.fromJson(Map<String, Object?> json) =>
      _$WhatsNewItemDtoFromJson(json);
}
