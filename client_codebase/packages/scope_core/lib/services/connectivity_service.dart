import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/services/logger_service.dart';

// Reactive stream of whether we actually have internet. Checks the device
// network first, then hits the backend health endpoint to rule out captive
// portals and offline routers.
@LazySingleton()
class ConnectivityService {
  ConnectivityService(this._remoteDbDataSource) {
    _initConnectivityListener();
  }
  final RemoteDbDataSource _remoteDbDataSource;

  final _connectivityController = BehaviorSubject<bool>.seeded(false);
  final Connectivity _connectivity = Connectivity();

  Stream<bool> get connectivityStream => _connectivityController.stream;
  bool get isConnected => _connectivityController.value;

  void _initConnectivityListener() {
    _connectivity.onConnectivityChanged.listen(
      (List<ConnectivityResult> results) async {
        await _updateConnectivityStatus(results);
      },
      onError: (Object error, StackTrace stackTrace) {
        LoggerService.logError(
          'Error listening to connectivity changes',
          error,
          stackTrace,
        );
      },
    );

    checkConnectivity();
  }

  Future<void> checkConnectivity() async {
    try {
      final results = await _connectivity.checkConnectivity();
      await _updateConnectivityStatus(results);
    } on Exception catch (error, stackTrace) {
      LoggerService.logError('Error checking connectivity', error, stackTrace);
      _connectivityController.add(false);
    }
  }

  Future<void> _updateConnectivityStatus(
    List<ConnectivityResult> results,
  ) async {
    // No network at all, skip the API call.
    if (results.contains(ConnectivityResult.none)) {
      _connectivityController.add(false);
      return;
    }

    final hasInternetAccess = await _verifyInternetAccess();

    _connectivityController.add(hasInternetAccess);
  }

  Future<bool> _verifyInternetAccess() async {
    try {
      final isOnline = await _remoteDbDataSource.checkHealth();
      return isOnline;
    } on Exception catch (error) {
      LoggerService.logDebug('Internet access verification failed: $error');
      return false;
    }
  }

  void dispose() {
    _connectivityController.close();
  }
}
