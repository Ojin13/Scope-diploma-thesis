part of 'whats_new_bloc.dart';

enum WhatsNewBlocStatus { initial, loading, loaded, error }

@freezed
abstract class WhatsNewBlocState with _$WhatsNewBlocState {
  const factory WhatsNewBlocState({
    @Default(WhatsNewBlocStatus.initial) WhatsNewBlocStatus status,
    @Default(<WhatsNewItem>[]) List<WhatsNewItem> items,
    DateTime? lastSeenAt,
  }) = _WhatsNewBlocState;

  const WhatsNewBlocState._();

  bool get hasUnseenItems {
    if (status != WhatsNewBlocStatus.loaded || items.isEmpty) {
      return false;
    }
    final seen = lastSeenAt;
    if (seen == null) {
      return true;
    }
    return items.any((item) => item.publishedAt.isAfter(seen));
  }
}
