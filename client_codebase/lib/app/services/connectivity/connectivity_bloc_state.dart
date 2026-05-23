part of 'connectivity_bloc.dart';

@freezed
sealed class ConnectivityBlocState with _$ConnectivityBlocState {
  const factory ConnectivityBlocState({required bool isConnected}) =
      _ConnectivityBlocState;
}
