import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';
import 'package:scope_core/layers/domain/models/onboarding/onboarding_enums.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';

class AppUserBuilder {
  String _id = 'test-user-id';
  String _userName = 'Test User';
  bool _isAnonymous = false;
  String _email = 'test@example.com';
  String? _profilePictureFilename;
  bool _isDeleted = false;
  int _goldAmount = 100;
  int _expAmount = 0;
  int _silverAmount = 0;
  AvatarClass? _avatarClass = AvatarClass.knight;
  OnboardingGender? _gender;
  int? _birthYear;
  DateTime _createdAt = DateTime(2025, 6, 15);
  DateTime _updatedAtUtc = DateTime.utc(2025, 6, 15);

  AppUserBuilder withId(String id) {
    _id = id;
    return this;
  }

  AppUserBuilder withUserName(String userName) {
    _userName = userName;
    return this;
  }

  AppUserBuilder anonymous() {
    _isAnonymous = true;
    return this;
  }

  AppUserBuilder withEmail(String email) {
    _email = email;
    return this;
  }

  AppUserBuilder withProfilePicture(String filename) {
    _profilePictureFilename = filename;
    return this;
  }

  AppUserBuilder deleted() {
    _isDeleted = true;
    return this;
  }

  AppUserBuilder withGoldAmount(int gold) {
    _goldAmount = gold;
    return this;
  }

  AppUserBuilder withExpAmount(int exp) {
    _expAmount = exp;
    return this;
  }

  AppUserBuilder withSilverAmount(int silver) {
    _silverAmount = silver;
    return this;
  }

  AppUserBuilder withAvatarClass(AvatarClass avatarClass) {
    _avatarClass = avatarClass;
    return this;
  }

  AppUserBuilder withGender(OnboardingGender gender) {
    _gender = gender;
    return this;
  }

  AppUserBuilder withBirthYear(int birthYear) {
    _birthYear = birthYear;
    return this;
  }

  AppUserBuilder withCreatedAt(DateTime date) {
    _createdAt = date;
    return this;
  }

  AppUserBuilder withUpdatedAtUtc(DateTime date) {
    _updatedAtUtc = date;
    return this;
  }

  AppUser build() => AppUser(
    id: _id,
    userName: _userName,
    isAnonymous: _isAnonymous,
    email: _email,
    profilePictureFilename: _profilePictureFilename,
    isDeleted: _isDeleted,
    goldAmount: _goldAmount,
    expAmount: _expAmount,
    silverAmount: _silverAmount,
    avatarClass: _avatarClass,
    gender: _gender,
    birthYear: _birthYear,
    createdAt: _createdAt,
    updatedAtUtc: _updatedAtUtc,
  );
}
