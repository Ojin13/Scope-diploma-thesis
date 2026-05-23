import 'package:cryptography/cryptography.dart';
import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/data/local/tables/time_periods/time_periods_table.dart';
import 'package:scope_core/services/analytics/analytics_constants.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/logger_service.dart';

import 'fakes.dart';

export 'fakes.dart';
export 'mocks.dart';

void initTestEnvironment() {
  LoggerService.isTestMode = true;
  EncryptionService.secureRandom = SecureRandom.forTesting();
  _registerAllFallbackValues();
}

void _registerAllFallbackValues() {
  registerFallbackValue(TimePeriodType.day);
  registerFallbackValue(EventAuthMethod.email);
  registerFallbackValue(DateTime(2025));

  registerFallbackValue(fallbackAnalyticsEvent);

  registerFallbackValue(FakeAppUser());
  registerFallbackValue(FakeTimePeriod());

  registerFallbackValue(FakeLoginDto());
  registerFallbackValue(FakeUserRegistrationDto());
  registerFallbackValue(FakeLinkWithEmail());
  registerFallbackValue(FakeUserModificationDto());
  registerFallbackValue(FakeUploadProfileImageDto());
  registerFallbackValue(FakePasswordResetDto());
  registerFallbackValue(FakeChangePasswordDto());
}
