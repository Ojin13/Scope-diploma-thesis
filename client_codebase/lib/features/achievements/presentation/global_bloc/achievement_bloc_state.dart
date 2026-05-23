part of 'achievement_bloc.dart';

enum AchievementBlocStatus { loading, loaded, error }

@freezed
sealed class AchievementBlocState with _$AchievementBlocState {
  const factory AchievementBlocState({
    @Default([]) List<AchievementDefinition> definitions,
    @Default({}) Map<String, double> unlockPercentages,
    @Default(AchievementBlocStatus.loading) AchievementBlocStatus status,
  }) = _AchievementBlocState;
}
