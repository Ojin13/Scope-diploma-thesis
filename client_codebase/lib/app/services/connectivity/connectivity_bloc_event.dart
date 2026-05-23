part of 'connectivity_bloc.dart';

@freezed
sealed class ConnectivityBlocEvent with _$ConnectivityBlocEvent {
  const factory ConnectivityBlocEvent.watchConnectivity() =
      _WatchConnectivityEvent;

  // Manual check without the stream.
  const factory ConnectivityBlocEvent.checkConnectivity() =
      _CheckConnectivityEvent;
}
