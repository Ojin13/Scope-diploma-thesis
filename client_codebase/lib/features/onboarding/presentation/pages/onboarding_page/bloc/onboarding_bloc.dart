import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope/features/onboarding/domain/models/onboarding_profile.dart';
import 'package:scope/features/onboarding/domain/services/onboarding_facade.dart';
import 'package:scope_core/scope_core.dart';
import 'package:scope_core/services/logger_service.dart';
import 'package:scope_core/utils/mockable_date.dart';

part 'onboarding_bloc_event.dart';
part 'onboarding_bloc_state.dart';
part 'onboarding_bloc.freezed.dart';

class OnboardingBloc extends Bloc<OnboardingBlocEvent, OnboardingBlocState> {
  OnboardingBloc({required OnboardingFacade onboardingFacade})
    : _onboardingFacade = onboardingFacade,
      super(const OnboardingBlocState()) {
    on<OnboardingBlocEvent>(_onEvent);

    add(const OnboardingBlocEvent.loadSavedProgress());
  }

  final OnboardingFacade _onboardingFacade;

  // profiling steps, excluding the account creation step
  static const int profilingStepCount = 5;
  static const int accountCreationPageIndex = 5;

  Future<void> _onEvent(
    OnboardingBlocEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    await event.map(
      loadSavedProgress: (e) => _onLoadSavedProgress(e, emit),
      nextPage: (e) => _onNextPage(e, emit),
      previousPage: (e) => _onPreviousPage(e, emit),
      skipToAccountCreation: (e) => _onSkipToAccountCreation(e, emit),
      toggleFocusArea: (e) => _onToggleFocusArea(e, emit),
      setExperienceLevel: (e) => _onSetExperienceLevel(e, emit),
      setGender: (e) => _onSetGender(e, emit),
      setBirthYear: (e) => _onSetBirthYear(e, emit),
      completeOnboarding: (e) => _onCompleteOnboarding(e, emit),
    );
  }

  Future<void> _onLoadSavedProgress(
    _LoadSavedProgressEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    final result = await _onboardingFacade.getOnboardingFromPrefsUseCase(
      NoParams(),
    );

    if (result case Success(:final value) when value != null) {
      emit(
        state.copyWith(
          focusAreas: value.focusAreas,
          experienceLevel: value.experienceLevel,
          gender: value.gender,
          birthYear: value.birthYear,
        ),
      );
    }
  }

  Future<void> _onNextPage(
    _NextPageEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    if (state.currentPage >= state.totalPages - 1) {
      return;
    }

    await _saveProgressToPrefs();
    emit(state.copyWith(currentPage: state.currentPage + 1));
  }

  Future<void> _onPreviousPage(
    _PreviousPageEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    if (state.currentPage <= 0) {
      return;
    }

    emit(state.copyWith(currentPage: state.currentPage - 1));
  }

  Future<void> _onSkipToAccountCreation(
    _SkipToAccountCreationEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    await _saveProgressToPrefs();
    emit(state.copyWith(currentPage: accountCreationPageIndex));
  }

  Future<void> _onToggleFocusArea(
    _ToggleFocusAreaEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    final updatedAreas = List<RealLifeStatType>.from(state.focusAreas);

    if (updatedAreas.contains(event.statType)) {
      updatedAreas.remove(event.statType);
    } else {
      updatedAreas.add(event.statType);
    }

    emit(state.copyWith(focusAreas: updatedAreas));
  }

  Future<void> _onSetExperienceLevel(
    _SetExperienceLevelEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    emit(state.copyWith(experienceLevel: event.level));
  }

  Future<void> _onSetGender(
    _SetGenderEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    emit(state.copyWith(gender: event.gender));
  }

  // mirrors backend validation in CreateUserCommandHandler
  static const int _maxAgeYears = 150;

  Future<void> _onSetBirthYear(
    _SetBirthYearEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    final currentYear = MockableDate.localNow().year;
    final minYear = currentYear - _maxAgeYears;
    if (event.birthYear < minYear || event.birthYear > currentYear) {
      LoggerService.logError(
        'Rejected invalid birth year: ${event.birthYear} '
        '(allowed range: $minYear-$currentYear)',
      );
      return;
    }
    emit(state.copyWith(birthYear: event.birthYear));
  }

  Future<void> _onCompleteOnboarding(
    _CompleteOnboardingEvent event,
    Emitter<OnboardingBlocState> emit,
  ) async {
    emit(state.copyWith(status: OnboardingStatus.saving));

    try {
      await _saveProgressToPrefs();

      final result = await _onboardingFacade.markOnboardingCompleteUseCase(
        NoParams(),
      );

      switch (result) {
        case Success():
          emit(state.copyWith(status: OnboardingStatus.completed));
        case Failure():
          emit(state.copyWith(status: OnboardingStatus.error));
      }
    } on Exception catch (e, stackTrace) {
      LoggerService.logError('Failed to complete onboarding', e, stackTrace);
      emit(state.copyWith(status: OnboardingStatus.error));
    }
  }

  Future<void> _saveProgressToPrefs() async {
    final profile = OnboardingProfile(
      focusAreas: state.focusAreas,
      experienceLevel: state.experienceLevel,
      gender: state.gender,
      birthYear: state.birthYear,
    );

    await _onboardingFacade.saveOnboardingToPrefsUseCase(profile);
  }
}
