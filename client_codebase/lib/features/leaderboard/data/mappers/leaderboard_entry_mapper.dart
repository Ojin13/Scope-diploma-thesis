import 'package:scope/features/leaderboard/domain/models/leaderboard_entry.dart';
import 'package:scope_core/layers/data/remote/dto/leaderboard/leaderboard_entry_dto.dart';
import 'package:scope_core/layers/domain/models/users/app_user.dart';

extension LeaderboardEntryDtoX on LeaderboardEntryDto {
  LeaderboardEntry toDomain() {
    return LeaderboardEntry(
      id: id,
      userName: userName,
      rank: rank,
      expAmount: expAmount,
      level: level,
      avatarClass: avatarClass,
      profilePictureFilename: profilePictureFilename,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      // user-facing timestamp, show in local time
      createdAt: createdAt.toLocal(),
    );
  }

  AppUser toAppUserStub() {
    return AppUser(
      id: id,
      userName: userName,
      isAnonymous: false,
      email: '',
      isDeleted: false,
      goldAmount: 0,
      expAmount: expAmount,
      armor: armor,
      strength: strength,
      intelligence: intelligence,
      speed: speed,
      luck: luck,
      vitality: vitality,
      avatarClass: avatarClass,
      profilePictureFilename: profilePictureFilename,
    );
  }
}
