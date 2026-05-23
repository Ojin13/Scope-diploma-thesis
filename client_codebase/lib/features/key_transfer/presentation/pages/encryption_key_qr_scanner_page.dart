import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:scope/app/router/typed_routes.dart';
import 'package:scope/features/key_transfer/presentation/bloc/key_transfer_bloc.dart';
import 'package:scope_design/scope_design.dart';

// target device: scans the QR shown by the source
class QrScannerPage extends StatefulWidget {
  const QrScannerPage({super.key});

  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  late final KeyTransferBloc _bloc;
  late final MobileScannerController _scannerController;
  bool _hasScanned = false;

  @override
  void initState() {
    super.initState();
    _bloc = GetIt.I<KeyTransferBloc>();
    _scannerController = MobileScannerController();
    _bloc.add(const KeyTransferEvent.startScanning());
  }

  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_hasScanned) {
      return;
    }

    final barcodes = capture.barcodes;
    if (barcodes.isEmpty) {
      return;
    }

    final code = barcodes.first.rawValue;
    if (code == null || code.isEmpty) {
      return;
    }

    _hasScanned = true;
    _scannerController.stop();
    _bloc.add(KeyTransferEvent.qrScanned(code));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: BlocListener<KeyTransferBloc, KeyTransferState>(
          listener: (context, state) {
            state.maybeWhen(
              enteringPin: (_) {
                const EncryptionKeyPinEntryRoute().pushReplacement(context);
              },
              error: (_) {
                // let the user rescan
                _hasScanned = false;
                _scannerController.start();
              },
              orElse: () {},
            );
          },
          child: Stack(
            children: [
              MobileScanner(
                controller: _scannerController,
                onDetect: _onDetect,
              ),
              _buildOverlay(context),
              _buildControls(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOverlay(BuildContext context) {
    return BlocBuilder<KeyTransferBloc, KeyTransferState>(
      builder: (context, state) {
        final isValidating = state.maybeWhen(
          validatingToken: () => true,
          orElse: () => false,
        );

        return Stack(
          children: [
            Positioned.fill(child: Container(color: Colors.black54)),
            Center(
              child: Container(
                width: 320,
                height: 320,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: isValidating
                        ? Theme.of(context).extension<AppColors>()!.primary
                        : Colors.white,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(AppRadius.baseRadius),
                ),
                child: isValidating
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : null,
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 100,
              left: 0,
              right: 0,
              child: AppText.body(
                isValidating
                    ? 'Validating QR code...'
                    : 'Point your camera at the QR code',
                textAlign: TextAlign.center,
                colorType: AppColorType.textDark,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildControls(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.close, color: Colors.white, size: 28),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => _scannerController.toggleTorch(),
                  icon: ValueListenableBuilder(
                    valueListenable: _scannerController,
                    builder: (context, state, child) {
                      return Icon(
                        state.torchState == TorchState.on
                            ? Icons.flash_on
                            : Icons.flash_off,
                        color: Colors.white,
                        size: 28,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: AppButton.text(
              text: 'Paste from Clipboard',
              icon: Icons.paste,
              iconPadding: const EdgeInsetsGeometry.only(right: AppSpacing.xs),
              onPressed: () async {
                final clipboardData = await Clipboard.getData(
                  Clipboard.kTextPlain,
                );
                if (clipboardData?.text != null &&
                    clipboardData!.text!.isNotEmpty) {
                  _hasScanned = true;
                  unawaited(_scannerController.stop());
                  _bloc.add(KeyTransferEvent.qrScanned(clipboardData.text!));
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
