import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'avatar_class_selection_state.freezed.dart';

enum AvatarClassSelectionStatus { idle, saving, completed, error }

@freezed
abstract class AvatarClassSelectionState with _$AvatarClassSelectionState {
  const factory AvatarClassSelectionState({
    AvatarClass? selectedClass,
    @Default(AvatarClassSelectionStatus.idle) AvatarClassSelectionStatus status,
  }) = _AvatarClassSelectionState;
}
