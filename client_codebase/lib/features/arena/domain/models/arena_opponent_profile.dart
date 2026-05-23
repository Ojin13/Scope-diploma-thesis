import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:scope_core/layers/data/local/tables/users/avatar_class.dart';

part 'arena_opponent_profile.freezed.dart';

@freezed
abstract class ArenaOpponentProfile with _$ArenaOpponentProfile {
  const factory ArenaOpponentProfile({
    required String id,
    required String userName,
    @Default(0) int expAmount,
    AvatarClass? avatarClass,
    String? profilePictureFilename,
  }) = _ArenaOpponentProfile;
}
