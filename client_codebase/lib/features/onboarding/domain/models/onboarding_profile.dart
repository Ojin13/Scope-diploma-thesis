import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/scope_core.dart';

part 'onboarding_profile.freezed.dart';
part 'onboarding_profile.g.dart';

@freezed
abstract class OnboardingProfile with _$OnboardingProfile {
  const factory OnboardingProfile({
    @Default([]) List<RealLifeStatType> focusAreas,
    OnboardingExperienceLevel? experienceLevel,
    OnboardingGender? gender,
    int? birthYear,
  }) = _OnboardingProfile;

  factory OnboardingProfile.fromJson(Map<String, dynamic> json) =>
      _$OnboardingProfileFromJson(json);
}
