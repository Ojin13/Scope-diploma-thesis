import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_rank.freezed.dart';

@freezed
abstract class UserRank with _$UserRank {
  const factory UserRank({
    required int rank,
    required int totalPlayers,
  }) = _UserRank;
}
