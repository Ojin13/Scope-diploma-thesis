part of 'onboarding_bloc.dart';

enum OnboardingStatus { idle, saving, completed, error }

@freezed
sealed class OnboardingBlocState with _$OnboardingBlocState {
  const factory OnboardingBlocState({
    @Default(0) int currentPage,
    @Default(6) int totalPages,
    @Default([]) List<RealLifeStatType> focusAreas,
    OnboardingExperienceLevel? experienceLevel,
    OnboardingGender? gender,
    int? birthYear,
    @Default(OnboardingStatus.idle) OnboardingStatus status,
  }) = _OnboardingBlocState;
}
