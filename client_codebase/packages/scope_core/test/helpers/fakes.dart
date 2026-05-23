import 'package:mocktail/mocktail.dart';
import 'package:scope_core/layers/domain/models/time_period/time_period.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/layers/domain/usecases/image_storage/dto/upload_profile_image_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/change_password_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/link_account_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/login_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/password_reset_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/user_modification_dto.dart';
import 'package:scope_core/layers/domain/usecases/users/dto/user_registration_dto.dart';
import 'package:scope_core/services/analytics/analytics_event.dart';

const fallbackAnalyticsEvent = AnalyticsEvent.signOut();

class FakeAppUser extends Fake implements AppUser {}

class FakeTimePeriod extends Fake implements TimePeriod {}

class FakeLoginDto extends Fake implements LoginDto {}

class FakeUserRegistrationDto extends Fake implements UserRegistrationDto {}

class FakeLinkWithEmail extends Fake implements LinkWithEmail {}

class FakeUserModificationDto extends Fake implements UserModificationDto {}

class FakeUploadProfileImageDto extends Fake implements UploadProfileImageDto {}

class FakePasswordResetDto extends Fake implements PasswordResetDto {}

class FakeChangePasswordDto extends Fake implements ChangePasswordDto {}
