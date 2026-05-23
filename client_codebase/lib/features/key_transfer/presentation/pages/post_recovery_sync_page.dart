import 'package:flutter/material.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/app/sync/sync_service.dart';
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/notification/domain/usecases/notification_permission_result.dart';
import 'package:scope/features/notification/domain/usecases/request_notification_permission_usecase.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/services/pending_post_reset_sync_holder.dart';
import 'package:scope_design/scope_design.dart';

// recovery path resets lastSyncTime and does a full sync, new users just pass through
class PostRecoverySyncPage extends StatefulWidget {
  const PostRecoverySyncPage({required this.isRecovery, super.key});

  final bool isRecovery;

  @override
  State<PostRecoverySyncPage> createState() => _PostRecoverySyncPageState();
}

class _PostRecoverySyncPageState extends State<PostRecoverySyncPage> {
  @override
  void initState() {
    super.initState();
    _setupAndNavigate();
  }

  Future<void> _setupAndNavigate() async {
    final minDisplayFuture = Future<void>.delayed(const Duration(seconds: 3));

    if (widget.isRecovery) {
      final syncService = getIt<SyncService>();

      // epoch so the server returns everything
      await syncService.resetLastSyncTime();

      final syncResult = await syncService.performSync();
      switch (syncResult) {
        case Success():
          LoggerService.logDebug('Post-recovery full sync completed');
        case Failure(:final message):
          LoggerService.logWarning('Post-recovery full sync failed: $message');
      }
    }

    await minDisplayFuture;

    // remote-reset teardown may defer a snackbar, show it on top of home
    final deferredMessage = getIt<PendingPostResetSyncHolder>()
        .consumeSnackbarMessage();

    // the OS permission state is the source of truth, no extra flag needed
    final permissionResult = await getIt<RequestNotificationPermissionUseCase>()
        .check();

    if (mounted) {
      final shouldPromptForNotifications =
          permissionResult == NotificationPermissionResult.denied;
      if (shouldPromptForNotifications) {
        const NotificationPermissionRoute().go(context);
      } else {
        const HabitListRoute().go(context);
      }
      if (deferredMessage != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          try {
            getIt<SnackBarService>().showSnackBar(
              message: deferredMessage,
              type: SnackBarType.success,
            );
          } on Exception catch (_) {}
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PageRoot(
      title: '',
      body: Center(
        child: AppLoader(
          loadingMessage: widget.isRecovery
              ? 'Syncing your data...'
              : 'Setting you up...',
        ),
      ),
    );
  }
}
