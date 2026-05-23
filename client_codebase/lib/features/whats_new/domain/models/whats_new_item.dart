import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/remote/dto/whats_new/whats_new_type.dart';

part 'whats_new_item.freezed.dart';

@freezed
abstract class WhatsNewItem with _$WhatsNewItem {
  const factory WhatsNewItem({
    required String id,
    required String title,
    required String body,
    required DateTime publishedAt,
    required WhatsNewType type,
  }) = _WhatsNewItem;
}
