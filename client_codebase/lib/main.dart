import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scope/app/app.dart';
import 'package:scope/app/start.dart';
import 'package:scope/firebase_options.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_design/scope_design.dart';

Future<void> main() async => runZonedGuarded<Future<void>>(
  () async {
    // Ensure Flutter bindings are initialized
    WidgetsFlutterBinding.ensureInitialized();

    // Lock orientation to portrait only
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    // Initialize Firebase
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    // Route auth calls to the local Firebase Auth emulator in debug builds.
    // Android emulator loopback points at the VM, not the host, so use 10.0.2.2
    // there; iOS simulator and desktop see the host as localhost directly.
    if (kDebugMode) {
      final host = defaultTargetPlatform == TargetPlatform.android
          ? '10.0.2.2'
          : 'localhost';
      await FirebaseAuth.instance.useAuthEmulator(host, 9099);
    }

    // Centralized app initialization (analytics, crashlytics, DI, etc.)
    await AppStart.initialize();

    // Handle uncaught errors
    FlutterError.onError = (FlutterErrorDetails details) {
      // Present error in debug mode
      FlutterError.presentError(details);

      // Record fatal error to Crashlytics
      if (!kDebugMode) {
        FirebaseCrashlytics.instance.recordFlutterFatalError(details);
      }
    };

    // Catch all uncaught !!platform!! errors and send to Crashlytics
    PlatformDispatcher.instance.onError = (Object error, StackTrace stack) {
      // Record fatal error to Crashlytics
      if (!kDebugMode) {
        FirebaseCrashlytics.instance.recordError(
          error,
          stack,
          fatal: true,
          reason: 'Uncaught platform error',
        );
      }

      return true;
    };

    // Replace the default grey screen (release) with a user-friendly error widget
    if (!kDebugMode) {
      ErrorWidget.builder = (FlutterErrorDetails details) {
        return AppErrorWidget(errorDetails: details);
      };
    }

    runApp(const AppRoot());
  },
  (error, stack) {
    // Catch all uncaught !!async!! errors and send to Crashlytics
    // These are true crashes that escaped error handling
    // These errors are not necessary caused by the Flutter itself
    if (!kDebugMode) {
      FirebaseCrashlytics.instance.recordError(
        error,
        stack,
        fatal: true,
        reason: 'Uncaught async error',
      );
    }
  },
);
