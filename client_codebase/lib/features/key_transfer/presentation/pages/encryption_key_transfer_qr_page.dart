import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:scope/app/di/injectable.dart';
import 'package:scope/app/services/modal_service.dart';
import 'package:scope/app/services/snackbar_service.dart'
    show SnackBarService, SnackBarType;
import 'package:scope/app/ui/templates/page_root.dart';
import 'package:scope/features/key_transfer/presentation/bloc/key_transfer_bloc.dart';
import 'package:scope_design/scope_design.dart';
import 'package:scope_design/widgets/icons/app_icon.dart';

// source device: shows QR and PIN
class KeyTransferQrPage extends StatefulWidget {
  const KeyTransferQrPage({super.key});

  @override
  State<KeyTransferQrPage> createState() => _KeyTransferQrPageState();
}

class _KeyTransferQrPageState extends State<KeyTransferQrPage> {
  late final KeyTransferBloc _bloc;
  late final SnackBarService _snackbarService;
  Timer? _countdownTimer;
  Duration _remainingTime = Duration.zero;

  @override
  void initState() {
    super.initState();
    _bloc = getIt<KeyTransferBloc>();
    _snackbarService = getIt<SnackBarService>();

    // resume countdown if QR still alive, otherwise expire it
    _bloc.state.maybeWhen(
      displayingQr: (_, _, expiresAt) {
        if (DateTime.now().isAfter(expiresAt)) {
          _bloc.add(const KeyTransferEvent.qrExpired());
        } else {
          _startCountdown(expiresAt);
        }
      },
      orElse: () {},
    );
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startCountdown(DateTime expiresAt) {
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      if (now.isAfter(expiresAt)) {
        timer.cancel();
        _bloc.add(const KeyTransferEvent.qrExpired());
      } else {
        setState(() {
          _remainingTime = expiresAt.difference(now);
        });
      }
    });
    setState(() {
      _remainingTime = expiresAt.difference(DateTime.now());
    });
  }

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  Future<void> _showCancelConfirmation(BuildContext context) async {
    final confirmed = await ModalService.showModal<bool>(
      modal: BaseModal(
        title: 'Cancel Transfer?',
        showCloseButton: false,
        content: AppText.body(
          'The transfer code will remain valid until it expires. '
          'If you start a new transfer, the current code will be invalidated.',
          colorType: AppColorType.textLight,
        ),
        actions: [
          AppButton.text(
            text: 'Keep Transfer',
            onPressed: () => context.pop(false),
          ),
          AppButton.text(
            text: 'Cancel Transfer',
            onPressed: () => context.pop(true),
          ),
        ],
      ),
    );

    if ((confirmed ?? false) && context.mounted) {
      _bloc.add(const KeyTransferEvent.cancelTransfer());
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: PageRoot(
        title: 'Transfer your data',
        body: BlocConsumer<KeyTransferBloc, KeyTransferState>(
          listener: (context, state) {
            state.maybeWhen(
              displayingQr: (qrContent, pin, expiresAt) {
                _startCountdown(expiresAt);
              },
              qrExpired: () {
                _countdownTimer?.cancel();
              },
              orElse: () {},
            );
          },
          builder: (context, state) {
            return state.maybeWhen(
              initial: _buildInitialContent,
              generatingQr: () => const Center(
                child: AppLoader(
                  loadingMessage: 'Generating transfer code...',
                ),
              ),
              displayingQr: (qrContent, pin, expiresAt) =>
                  _buildQrDisplay(context, qrContent, pin),
              qrExpired: () => _buildExpiredView(context),
              error: (message) => _buildErrorView(context, message),
              orElse: () => const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInitialContent() {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppSpacing.xxl * 2,
        bottom: AppSpacing.xl,
        left: AppSpacing.xl,
        right: AppSpacing.xl,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(
            icon: Icons.qr_code_2,
            color: AppColorType.primary,
            size: 75,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppText.title(
            'Transfer Encryption Key',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppText.body(
            'Transfer your encryption key to another device by '
            'scanning a QR code. You will also need to enter a '
            'PIN on the other device to complete the transfer.',
            textAlign: TextAlign.center,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.lg),
          AppButton.largePrimary(
            text: 'Start transfer',
            onPressed: () {
              _bloc.add(const KeyTransferEvent.generateQr());
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQrDisplay(BuildContext context, String qrContent, String pin) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          AppText.body(
            'Scan this QR code with your other device',
            textAlign: TextAlign.center,
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppContainer(
            backgroundColor: AppColorType.backgroundColor,
            padding: const EdgeInsets.all(AppSpacing.md),
            child: QrImageView(
              data: qrContent,
              size: 250,
              backgroundColor: Colors.white,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          AppText.body(
            'Enter this PIN on your other device:',
            colorType: AppColorType.textLight,
          ),
          const SizedBox(height: AppSpacing.sm),
          AppContainer(
            width: double.infinity,
            useDashedBorder: true,
            showBorder: true,
            borderColor: AppColorType.containerDecoration,
            backgroundColor: AppColorType.container,
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: AppText.heading(
              pin,
              boldText: true,
              color: AppColorType.primary,
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppContainer(
            backgroundColor: AppColorType.containerDark,
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppIcon(
                  icon: Icons.timer_outlined,
                  color: _remainingTime.inSeconds < 60
                      ? AppColorType.error
                      : AppColorType.textLight,
                ),
                const SizedBox(width: AppSpacing.sm),
                AppText.body(
                  'Expires in ${_formatDuration(_remainingTime)}',
                  colorType: _remainingTime.inSeconds < 60
                      ? AppColorType.error
                      : AppColorType.textLight,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          AppButton.text(
            showBorder: true,
            text: 'Copy Transfer Code',
            icon: Icons.copy,
            smallText: true,
            iconPadding: const EdgeInsetsGeometry.all(AppSpacing.xs),
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: qrContent));
              _snackbarService.showSnackBar(
                message: 'Transfer code copied to clipboard',
                type: SnackBarType.success,
              );
            },
          ),

          AppButton.text(
            text: 'Cancel',
            onPressed: () => _showCancelConfirmation(context),
          ),
        ],
      ),
    );
  }

  Widget _buildExpiredView(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppIcon(
              icon: Icons.timer_off_outlined,
              size: 64,
              color: AppColorType.error,
            ),
            const SizedBox(height: AppSpacing.md),
            AppText.title('QR Code Expired', textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.sm),
            AppText.body(
              'The QR code has expired. Generate a new one to continue.',
              textAlign: TextAlign.center,
              colorType: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton.largePrimary(
              text: 'Generate New QR',
              onPressed: () {
                _bloc.add(const KeyTransferEvent.generateQr());
              },
            ),
            const SizedBox(height: AppSpacing.md),
            AppButton.text(text: 'Cancel', onPressed: () => context.pop()),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorView(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const AppIcon(
              icon: Icons.error_outline,
              size: 64,
              color: AppColorType.error,
            ),
            const SizedBox(height: AppSpacing.md),
            AppText.title('Error', textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.sm),
            AppText.body(
              'Failed to generate QR code. Please try again.',
              textAlign: TextAlign.center,
              colorType: AppColorType.textLight,
            ),
            const SizedBox(height: AppSpacing.lg),
            AppButton.largePrimary(
              text: 'Try Again',
              onPressed: () {
                _bloc.add(const KeyTransferEvent.generateQr());
              },
            ),
            const SizedBox(height: AppSpacing.md),
            AppButton.text(text: 'Cancel', onPressed: () => context.pop()),
          ],
        ),
      ),
    );
  }
}
