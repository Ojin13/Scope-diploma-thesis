import 'package:bloc/bloc.dart';
import 'package:scope_core/scope_core.dart';

enum ChangePasswordStatus { idle, loading, success, failed }

class ChangePasswordCubit extends Cubit<ChangePasswordStatus> {
  ChangePasswordCubit(this._changePasswordUseCase)
    : super(ChangePasswordStatus.idle);

  final ChangePasswordUseCase _changePasswordUseCase;

  Future<void> changePassword(ChangePasswordDto dto) async {
    emit(ChangePasswordStatus.loading);

    final result = await _changePasswordUseCase(dto);

    switch (result) {
      case Success():
        emit(ChangePasswordStatus.success);
      case Failure():
        emit(ChangePasswordStatus.failed);
    }
  }
}
