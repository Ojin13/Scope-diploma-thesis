part of 'checklist_bloc.dart';

enum ChecklistBlocStatus { loading, loaded, error }

@freezed
sealed class ChecklistBlocState with _$ChecklistBlocState {
  const factory ChecklistBlocState({
    @Default([]) List<ChecklistItem> items,
    @Default(ChecklistBlocStatus.loading) ChecklistBlocStatus status,
    @Default(false) bool hasCompletedChecklist,
  }) = _ChecklistBlocState;
}
