import 'dart:math';

import 'package:scope_core/layers/data/local/drift_database.dart';
import 'package:scope_core/layers/data/remote/dto/users/user_dto.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';
import 'package:scope_core/services/logger_service.dart';

class UserMapper {
  static Future<AppUser> toDomain(
    UsersTableData entity,
    Future<String> Function(String) decryptFunction,
  ) async {
    return entity.toDomain(decryptFunction);
  }

  static Future<UsersTableData> toEntity(
    AppUser domain, {
    required bool isDeleted,
    required bool needsSync,
    required Future<String> Function(String) encryptFunction,
  }) async {
    return domain.toEntity(
      needsSync: needsSync,
      encryptFunction: encryptFunction,
    );
  }

  static AppUser fromDto(UserDto dto) {
    // Log server currency on every user sync. If these diverge from the
    // prior grantExp values, the GrantReward event isn't landing.
    LoggerService.logDebug(
      'Sync user from server: exp=${dto.expAmount} '
      'gold=${dto.goldAmount} silver=${dto.silverAmount}',
    );
    return dto.toDomain();
  }

  static UserDto toDto(AppUser domain) {
    return domain.toDto();
  }
}

extension UsersTableDataX on UsersTableData {
  Future<AppUser> toDomain(
    Future<String> Function(String) decryptFunction,
  ) async {
    return AppUser(
      id: id,
      userName: userName,
      isAnonymous: isAnonymous,
      email: email,
      profilePictureFilename: profilePictureFilename,
      isDeleted: isDeleted,
      goldAmount: max(0, goldAmount),
      expAmount: max(0, expAmount),
      silverAmount: max(0, silverAmount),
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      realLifeStrength: realLifeStrength,
      realLifeIntelligence: realLifeIntelligence,
      realLifeSocial: realLifeSocial,
      realLifeVitality: realLifeVitality,
      realLifeClarity: realLifeClarity,
      realLifeCharisma: realLifeCharisma,
      realLifeWillpower: realLifeWillpower,
      avatarClass: avatarClass,
      hasCompletedChecklist: hasCompletedChecklist,
      gender: gender,
      birthYear: birthYear,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      appleUserIdentifier: appleUserIdentifier,
      lastResetAtUtc: lastResetAtUtc,
    );
  }
}

extension UserX on AppUser {
  Future<UsersTableData> toEntity({
    required Future<String> Function(String) encryptFunction,
    bool needsSync = true,
  }) async {
    return UsersTableData(
      id: id,
      createdAt: createdAt,
      updatedAtUtc: updatedAtUtc,
      needsSync: needsSync,
      isDeleted: isDeleted,
      userName: userName,
      isAnonymous: isAnonymous,
      email: email,
      profilePictureFilename: profilePictureFilename,
      goldAmount: goldAmount,
      expAmount: expAmount,
      silverAmount: silverAmount,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      realLifeStrength: realLifeStrength,
      realLifeIntelligence: realLifeIntelligence,
      realLifeSocial: realLifeSocial,
      realLifeVitality: realLifeVitality,
      realLifeClarity: realLifeClarity,
      realLifeCharisma: realLifeCharisma,
      realLifeWillpower: realLifeWillpower,
      avatarClass: avatarClass,
      hasCompletedChecklist: hasCompletedChecklist,
      gender: gender,
      birthYear: birthYear,
      appleUserIdentifier: appleUserIdentifier,
      lastResetAtUtc: lastResetAtUtc,
    );
  }

  UserDto toDto() {
    return UserDto(
      id: id,
      userName: userName,
      email: email,
      isAnonymous: isAnonymous,
      profilePictureFilename: profilePictureFilename,
      goldAmount: goldAmount,
      expAmount: expAmount,
      silverAmount: silverAmount,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      realLifeStrength: realLifeStrength,
      realLifeIntelligence: realLifeIntelligence,
      realLifeSocial: realLifeSocial,
      realLifeVitality: realLifeVitality,
      realLifeClarity: realLifeClarity,
      realLifeCharisma: realLifeCharisma,
      realLifeWillpower: realLifeWillpower,
      hasCompletedChecklist: hasCompletedChecklist,
      avatarClass: avatarClass,
      gender: gender,
      birthYear: birthYear,
      createdAt: createdAt.toUtc(),
      updatedAt: updatedAtUtc.toUtc(),
      isDeleted: isDeleted,
    );
  }
}

extension UserDtoX on UserDto {
  AppUser toDomain() {
    return AppUser(
      id: id,
      userName: userName,
      isAnonymous: isAnonymous,
      email: email,
      profilePictureFilename: profilePictureFilename,
      goldAmount: max(0, goldAmount),
      expAmount: max(0, expAmount),
      silverAmount: max(0, silverAmount),
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      realLifeStrength: realLifeStrength,
      realLifeIntelligence: realLifeIntelligence,
      realLifeSocial: realLifeSocial,
      realLifeVitality: realLifeVitality,
      realLifeClarity: realLifeClarity,
      realLifeCharisma: realLifeCharisma,
      realLifeWillpower: realLifeWillpower,
      hasCompletedChecklist: hasCompletedChecklist,
      avatarClass: avatarClass,
      gender: gender,
      birthYear: birthYear,
      isDeleted: isDeleted,
      createdAt: createdAt.toLocal(),
      updatedAtUtc: updatedAt.toUtc(),
    );
  }
}
