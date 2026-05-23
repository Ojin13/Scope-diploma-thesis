import 'dart:convert';

import 'package:crypto/crypto.dart' as crypto;
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';
import 'package:scope_core/utils/result.dart';

@lazySingleton
class HmacSigningInterceptor extends Interceptor {
  HmacSigningInterceptor(this._secureStorageRepository);

  final SecureStorageRepository _secureStorageRepository;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final keyResult = await _secureStorageRepository.getHmacKey();

      if (keyResult is Failure) {
        handler.next(options);
        return;
      }

      final keyBytes = base64Decode(keyResult.getValue()!);
      // Backend expects seconds precision.
      final timestamp = MockableDate.utcNow().millisecondsSinceEpoch ~/ 1000;
      final method = options.method.toUpperCase();
      final path = _buildSigningPath(options.uri);
      final body = _extractBody(options.data);

      final payload = '$method\n$path\n$timestamp\n$body';
      final hmac = crypto.Hmac(crypto.sha256, keyBytes);
      final digest = hmac.convert(utf8.encode(payload));

      options.headers['X-Timestamp'] = timestamp.toString();
      options.headers['X-HMAC'] = digest.toString();

      handler.next(options);
    } on Exception catch (e, stackTrace) {
      LoggerService.logError(
        'HmacSigningInterceptor: Failed to sign request',
        e,
        stackTrace,
      );
      handler.next(options);
    }
  }

  String _buildSigningPath(Uri uri) {
    if (uri.query.isEmpty) {
      return uri.path;
    }
    return '${uri.path}?${uri.query}';
  }

  String _extractBody(dynamic data) {
    if (data == null || data is FormData) {
      return '';
    }
    if (data is String) {
      return data;
    }
    return jsonEncode(data);
  }
}
