import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:scope/features/auth/presentation/pages/avatar_class_selection_page/cubit/avatar_class_selection_state.dart';
import 'package:scope/features/profile/domain/services/profile_facade.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/scope_core.dart';

class AvatarClassSelectionCubit extends Cubit<AvatarClassSelectionState> {
  AvatarClassSelectionCubit(this._profileFacade)
    : super(const AvatarClassSelectionState());

  final ProfileFacade _profileFacade;

  void setSelectedClass(AvatarClass avatarClass) {
    emit(state.copyWith(selectedClass: avatarClass));
  }

  Future<void> confirmSelection() async {
    final selectedClass = state.selectedClass;
    if (selectedClass == null) {
      return;
    }

    emit(state.copyWith(status: AvatarClassSelectionStatus.saving));

    final result = await _profileFacade.selectAvatarClassUseCase.call(
      selectedClass,
    );

    switch (result) {
      case Success():
        emit(state.copyWith(status: AvatarClassSelectionStatus.completed));
      case Failure():
        emit(state.copyWith(status: AvatarClassSelectionStatus.error));
    }
  }
}
