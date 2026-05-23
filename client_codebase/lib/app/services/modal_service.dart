import 'package:flutter/material.dart';
import 'package:scope/app/router/app_router.dart';

class ModalService {
  // Returns null if dismissed.
  static Future<T?> showModal<T>({
    required Widget modal,
    BuildContext? customContext,
  }) async {
    return showDialog<T>(
      context: customContext ?? AppRouter.rootContext,
      barrierColor: Colors.black87,
      builder: (context) {
        return modal;
      },
    );
  }
}
