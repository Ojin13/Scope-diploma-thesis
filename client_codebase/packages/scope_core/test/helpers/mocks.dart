import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/api/api_client.dart';
import 'package:scope_core/layers/data/remote/remote_db_data_source.dart';
import 'package:scope_core/layers/domain/repository/auth/auth_repository.dart';
import 'package:scope_core/layers/domain/repository/image_storage/image_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/remote_config/remote_config_repository.dart';
import 'package:scope_core/layers/domain/repository/secure_storage/secure_storage_repository.dart';
import 'package:scope_core/layers/domain/repository/settings/settings_repository.dart';
import 'package:scope_core/layers/domain/repository/time_period/time_period_repository.dart';
import 'package:scope_core/layers/domain/repository/user/user_repository.dart';
import 'package:scope_core/layers/domain/services/post_auth_setup_service.dart';
import 'package:scope_core/services/analytics/analytics_service.dart';
import 'package:scope_core/services/encryption_service.dart';
import 'package:scope_core/services/performance/performance_service.dart';
import 'package:scope_core/services/session_cleanup_service.dart';
import 'package:scope_core/services/settings_service.dart';
import 'package:scope_core/services/translation_service.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

class MockUserRepository extends Mock implements UserRepository {}

class MockSettingsRepository extends Mock implements SettingsRepository {}

class MockSecureStorageRepository extends Mock
    implements SecureStorageRepository {}

class MockImageStorageRepository extends Mock
    implements ImageStorageRepository {}

class MockTimePeriodRepository extends Mock implements TimePeriodRepository {}

class MockRemoteConfigRepository extends Mock
    implements RemoteConfigRepository {}

class MockAnalyticsService extends Mock implements AnalyticsService {}

class MockEncryptionService extends Mock implements EncryptionService {}

class MockPerformanceService extends Mock implements PerformanceService {}

class MockSettingsService extends Mock implements SettingsService {}

class MockTranslationService extends Mock implements TranslationService {}

class MockPostAuthSetupService extends Mock implements PostAuthSetupService {}

class MockSessionCleanupService extends Mock implements SessionCleanupService {}

class MockRemoteDbDataSource extends Mock implements RemoteDbDataSource {}

class MockApiClient extends Mock implements ApiClient {}

class MockAppDatabase extends Mock implements AppDatabase {}
