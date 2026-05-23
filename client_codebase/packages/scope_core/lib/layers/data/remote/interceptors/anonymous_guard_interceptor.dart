import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/api_error_code.dart';

// Blocks anonymous users from hitting non-public endpoints. New endpoints
// are blocked by default until whitelisted.
@lazySingleton
class AnonymousGuardInterceptor extends Interceptor {
  AnonymousGuardInterceptor(this._firebaseAuth);
  final FirebaseAuth _firebaseAuth;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final user = _firebaseAuth.currentUser;

    if (user != null && user.isAnonymous && !_isAllowedForAnonymous(options)) {
      LoggerService.logWarning(
        'AnonymousGuardInterceptor: Blocked ${options.method} ${options.path}',
      );

      final response = Response(
        requestOptions: options,
        statusCode: 403,
        data: <String, Object>{
          'statusCode': 403,
          'errorCode': ApiErrorCode.accountRequired.serverCode!,
          'message': 'This action requires an account.',
        },
      );

      handler.reject(
        DioException(
          requestOptions: options,
          response: response,
          type: DioExceptionType.badResponse,
        ),
      );
      return;
    }

    handler.next(options);
  }

  // Whitelist of endpoints anonymous users can hit. Everything else is blocked.
  bool _isAllowedForAnonymous(RequestOptions options) {
    final path = options.path;
    final method = options.method.toUpperCase();

    if (method == 'GET') {
      if (path == '/api/v1/health') return true;

      // Browsing published habits. GET only, so PUT/DELETE stay blocked.
      if (path.startsWith('/api/v1/habits/premade')) return true;

      if (path == '/api/v1/whats-new') return true;
    }

    if (method == 'POST') {
      // Downloading public images (community banners, author avatars).
      if (path == '/api/v1/images/habit-banner/download-url') return true;
      if (path == '/api/v1/images/profile-picture/download-url') return true;

      // Bug report submission and screenshot upload.
      if (path == '/api/v1/bug-reports') return true;
      if (path == '/api/v1/images/bug-report/upload-url') return true;
    }

    return false;
  }
}
