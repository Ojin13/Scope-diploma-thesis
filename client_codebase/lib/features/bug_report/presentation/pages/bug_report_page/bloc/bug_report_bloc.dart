import 'dart:typed_data';

import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:scope/app/services/device_info_service.dart';
import 'package:scope/app/services/image_picker_service.dart';
import 'package:scope/app/services/snackbar_service.dart';
import 'package:scope/features/bug_report/domain/services/bug_report_facade.dart';
import 'package:scope/features/bug_report/presentation/pages/bug_report_page/dto/bug_report_submit_dto.dart';
import 'package:scope_core/layers/domain/usecases/bug_report/dto/bug_report_screenshot.dart';
import 'package:scope_core/layers/domain/usecases/bug_report/dto/submit_bug_report_params.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';

part 'bug_report_bloc.freezed.dart';
part 'bug_report_bloc_event.dart';
part 'bug_report_bloc_state.dart';

@injectable
class BugReportBloc extends Bloc<BugReportBlocEvent, BugReportBlocState> {
  BugReportBloc({
    required BugReportFacade bugReportFacade,
    required DeviceInfoService deviceInfoService,
    required SnackBarService snackBarService,
  }) : _bugReportFacade = bugReportFacade,
       _deviceInfoService = deviceInfoService,
       _snackBarService = snackBarService,
       super(const BugReportBlocState()) {
    on<BugReportBlocEvent>(
      (event, emit) => event.map(
        addScreenshot: (e) => _onAddScreenshot(e, emit),
        removeScreenshot: (e) => _onRemoveScreenshot(e, emit),
        submitBugReport: (e) => _onSubmitBugReport(e, emit),
      ),
    );
  }

  final BugReportFacade _bugReportFacade;
  final DeviceInfoService _deviceInfoService;
  final SnackBarService _snackBarService;

  static const _maxScreenshots = 3;

  void _onAddScreenshot(
    _AddScreenshot event,
    Emitter<BugReportBlocState> emit,
  ) {
    if (state.screenshots.length >= _maxScreenshots) {
      return;
    }

    emit(
      state.copyWith(
        screenshots: [
          ...state.screenshots,
          PickedImageResult(
            imageData: event.imageData,
            contentType: event.contentType,
          ),
        ],
      ),
    );
  }

  void _onRemoveScreenshot(
    _RemoveScreenshot event,
    Emitter<BugReportBlocState> emit,
  ) {
    if (event.index < 0 || event.index >= state.screenshots.length) {
      return;
    }

    final updated = [...state.screenshots]..removeAt(event.index);
    emit(state.copyWith(screenshots: updated));
  }

  Future<void> _onSubmitBugReport(
    _SubmitBugReport event,
    Emitter<BugReportBlocState> emit,
  ) async {
    emit(state.copyWith(status: BugReportStatus.submitting));

    try {
      final deviceMetadata = await _deviceInfoService.getDeviceMetadata();

      final params = SubmitBugReportParams(
        contactEmail: event.dto.contactEmail,
        description: event.dto.description,
        appVersion: deviceMetadata.appVersion,
        platform: deviceMetadata.platform,
        osVersion: deviceMetadata.osVersion,
        deviceModel: deviceMetadata.deviceModel,
        screenshots: state.screenshots
            .map(
              (s) => BugReportScreenshot(
                imageData: s.imageData,
                contentType: s.contentType,
              ),
            )
            .toList(),
      );

      final result = await _bugReportFacade.submitBugReportUseCase(params);

      switch (result) {
        case Success(:final value):
          emit(
            state.copyWith(
              status: BugReportStatus.success,
              reportId: value,
            ),
          );
        case Failure():
          emit(state.copyWith(status: BugReportStatus.error));
          _snackBarService.showSnackBar(
            message: 'Failed to submit bug report. Please try again.',
            type: SnackBarType.error,
          );
      }
    } on Exception catch (e, stackTrace) {
      const msg = 'Failed to submit bug report';
      LoggerService.logError(msg, e, stackTrace);
      emit(state.copyWith(status: BugReportStatus.error));
      _snackBarService.showSnackBar(
        message: 'Failed to submit bug report. Please try again.',
        type: SnackBarType.error,
      );
    }
  }
}
