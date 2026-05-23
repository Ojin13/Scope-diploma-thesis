import 'package:injectable/injectable.dart';
import 'package:scope/features/onboarding/domain/usecases/clear_onboarding_prefs_usecase.dart';
import 'package:scope/features/onboarding/domain/usecases/get_onboarding_from_prefs_usecase.dart';
import 'package:scope/features/onboarding/domain/usecases/mark_onboarding_complete_usecase.dart';
import 'package:scope/features/onboarding/domain/usecases/save_onboarding_to_prefs_usecase.dart';

@injectable
class OnboardingFacade {
  OnboardingFacade(
    this.saveOnboardingToPrefsUseCase,
    this.getOnboardingFromPrefsUseCase,
    this.clearOnboardingPrefsUseCase,
    this.markOnboardingCompleteUseCase,
  );

  final SaveOnboardingToPrefsUseCase saveOnboardingToPrefsUseCase;
  final GetOnboardingFromPrefsUseCase getOnboardingFromPrefsUseCase;
  final ClearOnboardingPrefsUseCase clearOnboardingPrefsUseCase;
  final MarkOnboardingCompleteUseCase markOnboardingCompleteUseCase;
}
