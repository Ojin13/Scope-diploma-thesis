part of 'settings_bloc.dart';

@freezed
sealed class SettingsBlocState with _$SettingsBlocState {
  const factory SettingsBlocState({
    required Settings settings,
    AppConfig? appConfig,
  }) = _SettingsBlocState;
}
