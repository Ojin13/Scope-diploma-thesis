import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/features/leaderboard/domain/models/user_equipment_profile.dart';
import 'package:scope/features/leaderboard/domain/services/leaderboard_facade.dart';
import 'package:scope_core/utils/result.dart';

part 'user_equipment_bloc.freezed.dart';
part 'user_equipment_bloc_event.dart';
part 'user_equipment_bloc_state.dart';

@injectable
class UserEquipmentBloc
    extends Bloc<UserEquipmentBlocEvent, UserEquipmentBlocState> {
  UserEquipmentBloc(this._facade) : super(const UserEquipmentBlocState()) {
    on<UserEquipmentBlocEvent>(_onEvent);
  }

  final LeaderboardFacade _facade;

  Future<void> _onEvent(
    UserEquipmentBlocEvent event,
    Emitter<UserEquipmentBlocState> emit,
  ) async {
    switch (event) {
      case _LoadUserEquipment(:final userId):
        await _onLoadUserEquipment(userId, emit);
    }
  }

  Future<void> _onLoadUserEquipment(
    String userId,
    Emitter<UserEquipmentBlocState> emit,
  ) async {
    emit(state.copyWith(blocStatus: UserEquipmentBlocStatus.loading));

    final result = await _facade.getUserEquipment(userId);

    switch (result) {
      case Success(:final value):
        emit(
          state.copyWith(
            blocStatus: UserEquipmentBlocStatus.loaded,
            profile: value,
          ),
        );
      case Failure():
        emit(state.copyWith(blocStatus: UserEquipmentBlocStatus.error));
    }
  }
}
