import 'dart:async';

import 'package:dio/dio.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/services/logger_service.dart';

@lazySingleton
class AppCheckInterceptor extends Interceptor {
  AppCheckInterceptor(this._firebaseAppCheck);

  final FirebaseAppCheck _firebaseAppCheck;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (kDebugMode) {
      handler.next(options);
      return;
    }

    try {
      // getToken has no internal timeout and can hang forever on a flaky
      // offline-to-online flip, wedging every Dio request (Dio's own
      // timeouts only start once the request is on the wire). Cap at 5s.
      // On timeout we fall through without the header, the backend 403s
      // and the sync retry path handles it.
      final appCheckToken = await _firebaseAppCheck.getToken().timeout(
        const Duration(seconds: 5),
      );

      if (appCheckToken != null) {
        options.headers['X-Firebase-AppCheck'] = appCheckToken;
      } else {
        LoggerService.logWarning(
          'AppCheckInterceptor: Failed to get App Check token, continuing without it',
        );
      }

      handler.next(options);
    } on TimeoutException catch (e) {
      // Separate log so bug reports can tell a hang apart from an error.
      LoggerService.logError(
        'AppCheckInterceptor: getToken() timed out, proceeding without token',
        e,
        StackTrace.current,
      );
      handler.next(options);
    } on Exception catch (e) {
      LoggerService.logError(
        'AppCheckInterceptor: Error getting App Check token',
        e,
        StackTrace.current,
      );
      handler.next(options);
    }
  }
}
