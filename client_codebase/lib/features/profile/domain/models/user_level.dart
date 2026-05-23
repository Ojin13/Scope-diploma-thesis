import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_level.freezed.dart';

@freezed
abstract class UserLevel with _$UserLevel {
  const factory UserLevel({
    required int level,
    required int totalExp,
    required int currentLevelExp,
    required int nextLevelExp,
  }) = _UserLevel;
}
