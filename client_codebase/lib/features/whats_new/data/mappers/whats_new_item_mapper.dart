import 'package:scope/features/whats_new/domain/models/whats_new_item.dart';
import 'package:scope_core/layers/data/remote/dto/whats_new/whats_new_item_dto.dart';

extension WhatsNewItemDtoX on WhatsNewItemDto {
  WhatsNewItem toDomain() {
    return WhatsNewItem(
      id: id,
      title: title,
      body: body,
      // shown as local date and compared with device seen time
      publishedAt: publishedAt.toLocal(),
      type: type,
    );
  }
}
