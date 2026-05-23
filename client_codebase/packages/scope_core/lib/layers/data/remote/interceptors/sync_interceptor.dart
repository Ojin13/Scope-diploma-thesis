import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/services/logger_service.dart';

@lazySingleton
class SyncInterceptor extends Interceptor {
  SyncInterceptor();

  static const String _syncPathSegment = '/sync';

  Future<void>? Function()? _performSyncFunction;

  Future<void>? Function()? get performSyncFunction => _performSyncFunction;

  set performSyncFunction(Future<void>? Function() performSyncFunction) {
    _performSyncFunction = performSyncFunction;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final requestPath = options.uri.path;
    final isSyncRequest = requestPath.contains(_syncPathSegment);

    // Avoid infinite loop if this is already the sync request.
    if (isSyncRequest) {
      handler.next(options);
      return;
    }

    final performSyncFunction = _performSyncFunction;
    if (performSyncFunction == null) {
      handler.next(options);
      return;
    }

    // Run sync first so local data is fresh before the actual request.
    try {
      await performSyncFunction();
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'SyncInterceptor: Error performing sync before request',
        e,
        stackTrace,
      );
    }

    handler.next(options);
  }
}
