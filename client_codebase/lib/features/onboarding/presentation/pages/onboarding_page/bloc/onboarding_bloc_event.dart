part of 'onboarding_bloc.dart';

@freezed
sealed class OnboardingBlocEvent with _$OnboardingBlocEvent {
  const factory OnboardingBlocEvent.loadSavedProgress() =
      _LoadSavedProgressEvent;

  const factory OnboardingBlocEvent.nextPage() = _NextPageEvent;

  const factory OnboardingBlocEvent.previousPage() = _PreviousPageEvent;

  const factory OnboardingBlocEvent.skipToAccountCreation() =
      _SkipToAccountCreationEvent;

  const factory OnboardingBlocEvent.toggleFocusArea(
    RealLifeStatType statType,
  ) = _ToggleFocusAreaEvent;

  const factory OnboardingBlocEvent.setExperienceLevel(
    OnboardingExperienceLevel level,
  ) = _SetExperienceLevelEvent;

  const factory OnboardingBlocEvent.setGender(
    OnboardingGender gender,
  ) = _SetGenderEvent;

  const factory OnboardingBlocEvent.setBirthYear(
    int birthYear,
  ) = _SetBirthYearEvent;

  const factory OnboardingBlocEvent.completeOnboarding() =
      _CompleteOnboardingEvent;
}
