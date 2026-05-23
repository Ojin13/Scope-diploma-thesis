import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/services/connectivity_service.dart';
import 'package:scope_core/services/logger_service.dart';

part 'connectivity_bloc_event.dart';
part 'connectivity_bloc_state.dart';
part 'connectivity_bloc.freezed.dart';

@singleton
class ConnectivityBloc
    extends Bloc<ConnectivityBlocEvent, ConnectivityBlocState> {
  ConnectivityBloc({required ConnectivityService connectivityService})
    : _connectivityService = connectivityService,
      super(const ConnectivityBlocState(isConnected: false)) {
    on<ConnectivityBlocEvent>(_onEvent);

    // Start watching connectivity changes
    add(const ConnectivityBlocEvent.watchConnectivity());
  }
  final ConnectivityService _connectivityService;

  Future<void> _onEvent(
    ConnectivityBlocEvent event,
    Emitter<ConnectivityBlocState> emit,
  ) async {
    await event.map(
      watchConnectivity: (e) => _onWatchConnectivity(e, emit),
      checkConnectivity: (e) => _onCheckConnectivity(e, emit),
    );
  }

  Future<void> _onWatchConnectivity(
    _WatchConnectivityEvent event,
    Emitter<ConnectivityBlocState> emit,
  ) async {
    try {
      await emit.forEach(
        _connectivityService.connectivityStream,
        onData: (isConnected) {
          return state.copyWith(isConnected: isConnected);
        },
      );
    } on Exception catch (error, stackTrace) {
      LoggerService.logError(
        'Error watching connectivity stream',
        error,
        stackTrace,
      );
    }
  }

  Future<void> _onCheckConnectivity(
    _CheckConnectivityEvent event,
    Emitter<ConnectivityBlocState> emit,
  ) async {
    try {
      LoggerService.logDebug('Manually checking connectivity status');
      await _connectivityService.checkConnectivity();
      // The stream will automatically update the state via emit.forEach
    } on Exception catch (error, stackTrace) {
      LoggerService.logError(
        'Error manually checking connectivity',
        error,
        stackTrace,
      );
    }
  }
}
