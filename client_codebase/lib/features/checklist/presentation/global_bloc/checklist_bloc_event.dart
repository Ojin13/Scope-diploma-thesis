part of 'checklist_bloc.dart';

@freezed
sealed class ChecklistBlocEvent with _$ChecklistBlocEvent {
  const factory ChecklistBlocEvent.watchItems() = _WatchItemsEvent;
  const factory ChecklistBlocEvent.seedItems() = _SeedItemsEvent;
  const factory ChecklistBlocEvent.completeItem(
    ChecklistItemType itemType,
  ) = _CompleteItemEvent;

  // app layer dispatches this once auth goes ready
  const factory ChecklistBlocEvent.retrySeeding() = _RetrySeedingEvent;
}
