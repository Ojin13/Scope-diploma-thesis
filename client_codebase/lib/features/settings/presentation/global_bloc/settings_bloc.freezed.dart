// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SettingsBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsBlocEvent()';
}


}

/// @nodoc
class $SettingsBlocEventCopyWith<$Res>  {
$SettingsBlocEventCopyWith(SettingsBlocEvent _, $Res Function(SettingsBlocEvent) __);
}


/// Adds pattern-matching-related methods to [SettingsBlocEvent].
extension SettingsBlocEventPatterns on SettingsBlocEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _SetThemeEvent value)?  setTheme,TResult Function( _SetAnalyticsConsentEvent value)?  setAnalyticsConsent,TResult Function( _SetHabitReminderEnabledEvent value)?  setHabitReminderEnabled,TResult Function( _SetHabitReminderTimeEvent value)?  setHabitReminderTime,TResult Function( _InitSettingsEvent value)?  initSettings,TResult Function( _WatchSettingsStreamEvent value)?  watchSettingsStream,TResult Function( _SetQuestNotificationsEnabledEvent value)?  setQuestNotificationsEnabled,TResult Function( _SetRetrospectionRemindersEnabledEvent value)?  setRetrospectionRemindersEnabled,TResult Function( _ResetSyncTimeEvent value)?  resetSyncTime,TResult Function( _WatchAppConfigEvent value)?  watchAppConfig,TResult Function( _SetTaskIndicatorSettingEvent value)?  setTaskIndicatorSetting,TResult Function( _UpdateUsernameEvent value)?  updateUsername,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SetThemeEvent() when setTheme != null:
return setTheme(_that);case _SetAnalyticsConsentEvent() when setAnalyticsConsent != null:
return setAnalyticsConsent(_that);case _SetHabitReminderEnabledEvent() when setHabitReminderEnabled != null:
return setHabitReminderEnabled(_that);case _SetHabitReminderTimeEvent() when setHabitReminderTime != null:
return setHabitReminderTime(_that);case _InitSettingsEvent() when initSettings != null:
return initSettings(_that);case _WatchSettingsStreamEvent() when watchSettingsStream != null:
return watchSettingsStream(_that);case _SetQuestNotificationsEnabledEvent() when setQuestNotificationsEnabled != null:
return setQuestNotificationsEnabled(_that);case _SetRetrospectionRemindersEnabledEvent() when setRetrospectionRemindersEnabled != null:
return setRetrospectionRemindersEnabled(_that);case _ResetSyncTimeEvent() when resetSyncTime != null:
return resetSyncTime(_that);case _WatchAppConfigEvent() when watchAppConfig != null:
return watchAppConfig(_that);case _SetTaskIndicatorSettingEvent() when setTaskIndicatorSetting != null:
return setTaskIndicatorSetting(_that);case _UpdateUsernameEvent() when updateUsername != null:
return updateUsername(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _SetThemeEvent value)  setTheme,required TResult Function( _SetAnalyticsConsentEvent value)  setAnalyticsConsent,required TResult Function( _SetHabitReminderEnabledEvent value)  setHabitReminderEnabled,required TResult Function( _SetHabitReminderTimeEvent value)  setHabitReminderTime,required TResult Function( _InitSettingsEvent value)  initSettings,required TResult Function( _WatchSettingsStreamEvent value)  watchSettingsStream,required TResult Function( _SetQuestNotificationsEnabledEvent value)  setQuestNotificationsEnabled,required TResult Function( _SetRetrospectionRemindersEnabledEvent value)  setRetrospectionRemindersEnabled,required TResult Function( _ResetSyncTimeEvent value)  resetSyncTime,required TResult Function( _WatchAppConfigEvent value)  watchAppConfig,required TResult Function( _SetTaskIndicatorSettingEvent value)  setTaskIndicatorSetting,required TResult Function( _UpdateUsernameEvent value)  updateUsername,}){
final _that = this;
switch (_that) {
case _SetThemeEvent():
return setTheme(_that);case _SetAnalyticsConsentEvent():
return setAnalyticsConsent(_that);case _SetHabitReminderEnabledEvent():
return setHabitReminderEnabled(_that);case _SetHabitReminderTimeEvent():
return setHabitReminderTime(_that);case _InitSettingsEvent():
return initSettings(_that);case _WatchSettingsStreamEvent():
return watchSettingsStream(_that);case _SetQuestNotificationsEnabledEvent():
return setQuestNotificationsEnabled(_that);case _SetRetrospectionRemindersEnabledEvent():
return setRetrospectionRemindersEnabled(_that);case _ResetSyncTimeEvent():
return resetSyncTime(_that);case _WatchAppConfigEvent():
return watchAppConfig(_that);case _SetTaskIndicatorSettingEvent():
return setTaskIndicatorSetting(_that);case _UpdateUsernameEvent():
return updateUsername(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _SetThemeEvent value)?  setTheme,TResult? Function( _SetAnalyticsConsentEvent value)?  setAnalyticsConsent,TResult? Function( _SetHabitReminderEnabledEvent value)?  setHabitReminderEnabled,TResult? Function( _SetHabitReminderTimeEvent value)?  setHabitReminderTime,TResult? Function( _InitSettingsEvent value)?  initSettings,TResult? Function( _WatchSettingsStreamEvent value)?  watchSettingsStream,TResult? Function( _SetQuestNotificationsEnabledEvent value)?  setQuestNotificationsEnabled,TResult? Function( _SetRetrospectionRemindersEnabledEvent value)?  setRetrospectionRemindersEnabled,TResult? Function( _ResetSyncTimeEvent value)?  resetSyncTime,TResult? Function( _WatchAppConfigEvent value)?  watchAppConfig,TResult? Function( _SetTaskIndicatorSettingEvent value)?  setTaskIndicatorSetting,TResult? Function( _UpdateUsernameEvent value)?  updateUsername,}){
final _that = this;
switch (_that) {
case _SetThemeEvent() when setTheme != null:
return setTheme(_that);case _SetAnalyticsConsentEvent() when setAnalyticsConsent != null:
return setAnalyticsConsent(_that);case _SetHabitReminderEnabledEvent() when setHabitReminderEnabled != null:
return setHabitReminderEnabled(_that);case _SetHabitReminderTimeEvent() when setHabitReminderTime != null:
return setHabitReminderTime(_that);case _InitSettingsEvent() when initSettings != null:
return initSettings(_that);case _WatchSettingsStreamEvent() when watchSettingsStream != null:
return watchSettingsStream(_that);case _SetQuestNotificationsEnabledEvent() when setQuestNotificationsEnabled != null:
return setQuestNotificationsEnabled(_that);case _SetRetrospectionRemindersEnabledEvent() when setRetrospectionRemindersEnabled != null:
return setRetrospectionRemindersEnabled(_that);case _ResetSyncTimeEvent() when resetSyncTime != null:
return resetSyncTime(_that);case _WatchAppConfigEvent() when watchAppConfig != null:
return watchAppConfig(_that);case _SetTaskIndicatorSettingEvent() when setTaskIndicatorSetting != null:
return setTaskIndicatorSetting(_that);case _UpdateUsernameEvent() when updateUsername != null:
return updateUsername(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( ThemeMode themeMode)?  setTheme,TResult Function( bool isEnabled)?  setAnalyticsConsent,TResult Function( bool isEnabled)?  setHabitReminderEnabled,TResult Function( int minuteOfDay)?  setHabitReminderTime,TResult Function()?  initSettings,TResult Function()?  watchSettingsStream,TResult Function( bool isEnabled)?  setQuestNotificationsEnabled,TResult Function( bool isEnabled)?  setRetrospectionRemindersEnabled,TResult Function()?  resetSyncTime,TResult Function()?  watchAppConfig,TResult Function( String key,  bool value)?  setTaskIndicatorSetting,TResult Function( String username)?  updateUsername,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SetThemeEvent() when setTheme != null:
return setTheme(_that.themeMode);case _SetAnalyticsConsentEvent() when setAnalyticsConsent != null:
return setAnalyticsConsent(_that.isEnabled);case _SetHabitReminderEnabledEvent() when setHabitReminderEnabled != null:
return setHabitReminderEnabled(_that.isEnabled);case _SetHabitReminderTimeEvent() when setHabitReminderTime != null:
return setHabitReminderTime(_that.minuteOfDay);case _InitSettingsEvent() when initSettings != null:
return initSettings();case _WatchSettingsStreamEvent() when watchSettingsStream != null:
return watchSettingsStream();case _SetQuestNotificationsEnabledEvent() when setQuestNotificationsEnabled != null:
return setQuestNotificationsEnabled(_that.isEnabled);case _SetRetrospectionRemindersEnabledEvent() when setRetrospectionRemindersEnabled != null:
return setRetrospectionRemindersEnabled(_that.isEnabled);case _ResetSyncTimeEvent() when resetSyncTime != null:
return resetSyncTime();case _WatchAppConfigEvent() when watchAppConfig != null:
return watchAppConfig();case _SetTaskIndicatorSettingEvent() when setTaskIndicatorSetting != null:
return setTaskIndicatorSetting(_that.key,_that.value);case _UpdateUsernameEvent() when updateUsername != null:
return updateUsername(_that.username);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( ThemeMode themeMode)  setTheme,required TResult Function( bool isEnabled)  setAnalyticsConsent,required TResult Function( bool isEnabled)  setHabitReminderEnabled,required TResult Function( int minuteOfDay)  setHabitReminderTime,required TResult Function()  initSettings,required TResult Function()  watchSettingsStream,required TResult Function( bool isEnabled)  setQuestNotificationsEnabled,required TResult Function( bool isEnabled)  setRetrospectionRemindersEnabled,required TResult Function()  resetSyncTime,required TResult Function()  watchAppConfig,required TResult Function( String key,  bool value)  setTaskIndicatorSetting,required TResult Function( String username)  updateUsername,}) {final _that = this;
switch (_that) {
case _SetThemeEvent():
return setTheme(_that.themeMode);case _SetAnalyticsConsentEvent():
return setAnalyticsConsent(_that.isEnabled);case _SetHabitReminderEnabledEvent():
return setHabitReminderEnabled(_that.isEnabled);case _SetHabitReminderTimeEvent():
return setHabitReminderTime(_that.minuteOfDay);case _InitSettingsEvent():
return initSettings();case _WatchSettingsStreamEvent():
return watchSettingsStream();case _SetQuestNotificationsEnabledEvent():
return setQuestNotificationsEnabled(_that.isEnabled);case _SetRetrospectionRemindersEnabledEvent():
return setRetrospectionRemindersEnabled(_that.isEnabled);case _ResetSyncTimeEvent():
return resetSyncTime();case _WatchAppConfigEvent():
return watchAppConfig();case _SetTaskIndicatorSettingEvent():
return setTaskIndicatorSetting(_that.key,_that.value);case _UpdateUsernameEvent():
return updateUsername(_that.username);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( ThemeMode themeMode)?  setTheme,TResult? Function( bool isEnabled)?  setAnalyticsConsent,TResult? Function( bool isEnabled)?  setHabitReminderEnabled,TResult? Function( int minuteOfDay)?  setHabitReminderTime,TResult? Function()?  initSettings,TResult? Function()?  watchSettingsStream,TResult? Function( bool isEnabled)?  setQuestNotificationsEnabled,TResult? Function( bool isEnabled)?  setRetrospectionRemindersEnabled,TResult? Function()?  resetSyncTime,TResult? Function()?  watchAppConfig,TResult? Function( String key,  bool value)?  setTaskIndicatorSetting,TResult? Function( String username)?  updateUsername,}) {final _that = this;
switch (_that) {
case _SetThemeEvent() when setTheme != null:
return setTheme(_that.themeMode);case _SetAnalyticsConsentEvent() when setAnalyticsConsent != null:
return setAnalyticsConsent(_that.isEnabled);case _SetHabitReminderEnabledEvent() when setHabitReminderEnabled != null:
return setHabitReminderEnabled(_that.isEnabled);case _SetHabitReminderTimeEvent() when setHabitReminderTime != null:
return setHabitReminderTime(_that.minuteOfDay);case _InitSettingsEvent() when initSettings != null:
return initSettings();case _WatchSettingsStreamEvent() when watchSettingsStream != null:
return watchSettingsStream();case _SetQuestNotificationsEnabledEvent() when setQuestNotificationsEnabled != null:
return setQuestNotificationsEnabled(_that.isEnabled);case _SetRetrospectionRemindersEnabledEvent() when setRetrospectionRemindersEnabled != null:
return setRetrospectionRemindersEnabled(_that.isEnabled);case _ResetSyncTimeEvent() when resetSyncTime != null:
return resetSyncTime();case _WatchAppConfigEvent() when watchAppConfig != null:
return watchAppConfig();case _SetTaskIndicatorSettingEvent() when setTaskIndicatorSetting != null:
return setTaskIndicatorSetting(_that.key,_that.value);case _UpdateUsernameEvent() when updateUsername != null:
return updateUsername(_that.username);case _:
  return null;

}
}

}

/// @nodoc


class _SetThemeEvent implements SettingsBlocEvent {
  const _SetThemeEvent(this.themeMode);
  

 final  ThemeMode themeMode;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetThemeEventCopyWith<_SetThemeEvent> get copyWith => __$SetThemeEventCopyWithImpl<_SetThemeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetThemeEvent&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode);

@override
String toString() {
  return 'SettingsBlocEvent.setTheme(themeMode: $themeMode)';
}


}

/// @nodoc
abstract mixin class _$SetThemeEventCopyWith<$Res> implements $SettingsBlocEventCopyWith<$Res> {
  factory _$SetThemeEventCopyWith(_SetThemeEvent value, $Res Function(_SetThemeEvent) _then) = __$SetThemeEventCopyWithImpl;
@useResult
$Res call({
 ThemeMode themeMode
});




}
/// @nodoc
class __$SetThemeEventCopyWithImpl<$Res>
    implements _$SetThemeEventCopyWith<$Res> {
  __$SetThemeEventCopyWithImpl(this._self, this._then);

  final _SetThemeEvent _self;
  final $Res Function(_SetThemeEvent) _then;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? themeMode = null,}) {
  return _then(_SetThemeEvent(
null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,
  ));
}


}

/// @nodoc


class _SetAnalyticsConsentEvent implements SettingsBlocEvent {
  const _SetAnalyticsConsentEvent({required this.isEnabled});
  

 final  bool isEnabled;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetAnalyticsConsentEventCopyWith<_SetAnalyticsConsentEvent> get copyWith => __$SetAnalyticsConsentEventCopyWithImpl<_SetAnalyticsConsentEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetAnalyticsConsentEvent&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,isEnabled);

@override
String toString() {
  return 'SettingsBlocEvent.setAnalyticsConsent(isEnabled: $isEnabled)';
}


}

/// @nodoc
abstract mixin class _$SetAnalyticsConsentEventCopyWith<$Res> implements $SettingsBlocEventCopyWith<$Res> {
  factory _$SetAnalyticsConsentEventCopyWith(_SetAnalyticsConsentEvent value, $Res Function(_SetAnalyticsConsentEvent) _then) = __$SetAnalyticsConsentEventCopyWithImpl;
@useResult
$Res call({
 bool isEnabled
});




}
/// @nodoc
class __$SetAnalyticsConsentEventCopyWithImpl<$Res>
    implements _$SetAnalyticsConsentEventCopyWith<$Res> {
  __$SetAnalyticsConsentEventCopyWithImpl(this._self, this._then);

  final _SetAnalyticsConsentEvent _self;
  final $Res Function(_SetAnalyticsConsentEvent) _then;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isEnabled = null,}) {
  return _then(_SetAnalyticsConsentEvent(
isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SetHabitReminderEnabledEvent implements SettingsBlocEvent {
  const _SetHabitReminderEnabledEvent({required this.isEnabled});
  

 final  bool isEnabled;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetHabitReminderEnabledEventCopyWith<_SetHabitReminderEnabledEvent> get copyWith => __$SetHabitReminderEnabledEventCopyWithImpl<_SetHabitReminderEnabledEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetHabitReminderEnabledEvent&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,isEnabled);

@override
String toString() {
  return 'SettingsBlocEvent.setHabitReminderEnabled(isEnabled: $isEnabled)';
}


}

/// @nodoc
abstract mixin class _$SetHabitReminderEnabledEventCopyWith<$Res> implements $SettingsBlocEventCopyWith<$Res> {
  factory _$SetHabitReminderEnabledEventCopyWith(_SetHabitReminderEnabledEvent value, $Res Function(_SetHabitReminderEnabledEvent) _then) = __$SetHabitReminderEnabledEventCopyWithImpl;
@useResult
$Res call({
 bool isEnabled
});




}
/// @nodoc
class __$SetHabitReminderEnabledEventCopyWithImpl<$Res>
    implements _$SetHabitReminderEnabledEventCopyWith<$Res> {
  __$SetHabitReminderEnabledEventCopyWithImpl(this._self, this._then);

  final _SetHabitReminderEnabledEvent _self;
  final $Res Function(_SetHabitReminderEnabledEvent) _then;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isEnabled = null,}) {
  return _then(_SetHabitReminderEnabledEvent(
isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SetHabitReminderTimeEvent implements SettingsBlocEvent {
  const _SetHabitReminderTimeEvent({required this.minuteOfDay});
  

 final  int minuteOfDay;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetHabitReminderTimeEventCopyWith<_SetHabitReminderTimeEvent> get copyWith => __$SetHabitReminderTimeEventCopyWithImpl<_SetHabitReminderTimeEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetHabitReminderTimeEvent&&(identical(other.minuteOfDay, minuteOfDay) || other.minuteOfDay == minuteOfDay));
}


@override
int get hashCode => Object.hash(runtimeType,minuteOfDay);

@override
String toString() {
  return 'SettingsBlocEvent.setHabitReminderTime(minuteOfDay: $minuteOfDay)';
}


}

/// @nodoc
abstract mixin class _$SetHabitReminderTimeEventCopyWith<$Res> implements $SettingsBlocEventCopyWith<$Res> {
  factory _$SetHabitReminderTimeEventCopyWith(_SetHabitReminderTimeEvent value, $Res Function(_SetHabitReminderTimeEvent) _then) = __$SetHabitReminderTimeEventCopyWithImpl;
@useResult
$Res call({
 int minuteOfDay
});




}
/// @nodoc
class __$SetHabitReminderTimeEventCopyWithImpl<$Res>
    implements _$SetHabitReminderTimeEventCopyWith<$Res> {
  __$SetHabitReminderTimeEventCopyWithImpl(this._self, this._then);

  final _SetHabitReminderTimeEvent _self;
  final $Res Function(_SetHabitReminderTimeEvent) _then;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? minuteOfDay = null,}) {
  return _then(_SetHabitReminderTimeEvent(
minuteOfDay: null == minuteOfDay ? _self.minuteOfDay : minuteOfDay // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _InitSettingsEvent implements SettingsBlocEvent {
  const _InitSettingsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InitSettingsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsBlocEvent.initSettings()';
}


}




/// @nodoc


class _WatchSettingsStreamEvent implements SettingsBlocEvent {
  const _WatchSettingsStreamEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchSettingsStreamEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsBlocEvent.watchSettingsStream()';
}


}




/// @nodoc


class _SetQuestNotificationsEnabledEvent implements SettingsBlocEvent {
  const _SetQuestNotificationsEnabledEvent({required this.isEnabled});
  

 final  bool isEnabled;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetQuestNotificationsEnabledEventCopyWith<_SetQuestNotificationsEnabledEvent> get copyWith => __$SetQuestNotificationsEnabledEventCopyWithImpl<_SetQuestNotificationsEnabledEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetQuestNotificationsEnabledEvent&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,isEnabled);

@override
String toString() {
  return 'SettingsBlocEvent.setQuestNotificationsEnabled(isEnabled: $isEnabled)';
}


}

/// @nodoc
abstract mixin class _$SetQuestNotificationsEnabledEventCopyWith<$Res> implements $SettingsBlocEventCopyWith<$Res> {
  factory _$SetQuestNotificationsEnabledEventCopyWith(_SetQuestNotificationsEnabledEvent value, $Res Function(_SetQuestNotificationsEnabledEvent) _then) = __$SetQuestNotificationsEnabledEventCopyWithImpl;
@useResult
$Res call({
 bool isEnabled
});




}
/// @nodoc
class __$SetQuestNotificationsEnabledEventCopyWithImpl<$Res>
    implements _$SetQuestNotificationsEnabledEventCopyWith<$Res> {
  __$SetQuestNotificationsEnabledEventCopyWithImpl(this._self, this._then);

  final _SetQuestNotificationsEnabledEvent _self;
  final $Res Function(_SetQuestNotificationsEnabledEvent) _then;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isEnabled = null,}) {
  return _then(_SetQuestNotificationsEnabledEvent(
isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _SetRetrospectionRemindersEnabledEvent implements SettingsBlocEvent {
  const _SetRetrospectionRemindersEnabledEvent({required this.isEnabled});
  

 final  bool isEnabled;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetRetrospectionRemindersEnabledEventCopyWith<_SetRetrospectionRemindersEnabledEvent> get copyWith => __$SetRetrospectionRemindersEnabledEventCopyWithImpl<_SetRetrospectionRemindersEnabledEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetRetrospectionRemindersEnabledEvent&&(identical(other.isEnabled, isEnabled) || other.isEnabled == isEnabled));
}


@override
int get hashCode => Object.hash(runtimeType,isEnabled);

@override
String toString() {
  return 'SettingsBlocEvent.setRetrospectionRemindersEnabled(isEnabled: $isEnabled)';
}


}

/// @nodoc
abstract mixin class _$SetRetrospectionRemindersEnabledEventCopyWith<$Res> implements $SettingsBlocEventCopyWith<$Res> {
  factory _$SetRetrospectionRemindersEnabledEventCopyWith(_SetRetrospectionRemindersEnabledEvent value, $Res Function(_SetRetrospectionRemindersEnabledEvent) _then) = __$SetRetrospectionRemindersEnabledEventCopyWithImpl;
@useResult
$Res call({
 bool isEnabled
});




}
/// @nodoc
class __$SetRetrospectionRemindersEnabledEventCopyWithImpl<$Res>
    implements _$SetRetrospectionRemindersEnabledEventCopyWith<$Res> {
  __$SetRetrospectionRemindersEnabledEventCopyWithImpl(this._self, this._then);

  final _SetRetrospectionRemindersEnabledEvent _self;
  final $Res Function(_SetRetrospectionRemindersEnabledEvent) _then;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isEnabled = null,}) {
  return _then(_SetRetrospectionRemindersEnabledEvent(
isEnabled: null == isEnabled ? _self.isEnabled : isEnabled // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _ResetSyncTimeEvent implements SettingsBlocEvent {
  const _ResetSyncTimeEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetSyncTimeEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsBlocEvent.resetSyncTime()';
}


}




/// @nodoc


class _WatchAppConfigEvent implements SettingsBlocEvent {
  const _WatchAppConfigEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchAppConfigEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SettingsBlocEvent.watchAppConfig()';
}


}




/// @nodoc


class _SetTaskIndicatorSettingEvent implements SettingsBlocEvent {
  const _SetTaskIndicatorSettingEvent({required this.key, required this.value});
  

 final  String key;
 final  bool value;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SetTaskIndicatorSettingEventCopyWith<_SetTaskIndicatorSettingEvent> get copyWith => __$SetTaskIndicatorSettingEventCopyWithImpl<_SetTaskIndicatorSettingEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SetTaskIndicatorSettingEvent&&(identical(other.key, key) || other.key == key)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode => Object.hash(runtimeType,key,value);

@override
String toString() {
  return 'SettingsBlocEvent.setTaskIndicatorSetting(key: $key, value: $value)';
}


}

/// @nodoc
abstract mixin class _$SetTaskIndicatorSettingEventCopyWith<$Res> implements $SettingsBlocEventCopyWith<$Res> {
  factory _$SetTaskIndicatorSettingEventCopyWith(_SetTaskIndicatorSettingEvent value, $Res Function(_SetTaskIndicatorSettingEvent) _then) = __$SetTaskIndicatorSettingEventCopyWithImpl;
@useResult
$Res call({
 String key, bool value
});




}
/// @nodoc
class __$SetTaskIndicatorSettingEventCopyWithImpl<$Res>
    implements _$SetTaskIndicatorSettingEventCopyWith<$Res> {
  __$SetTaskIndicatorSettingEventCopyWithImpl(this._self, this._then);

  final _SetTaskIndicatorSettingEvent _self;
  final $Res Function(_SetTaskIndicatorSettingEvent) _then;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? key = null,Object? value = null,}) {
  return _then(_SetTaskIndicatorSettingEvent(
key: null == key ? _self.key : key // ignore: cast_nullable_to_non_nullable
as String,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _UpdateUsernameEvent implements SettingsBlocEvent {
  const _UpdateUsernameEvent({required this.username});
  

 final  String username;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateUsernameEventCopyWith<_UpdateUsernameEvent> get copyWith => __$UpdateUsernameEventCopyWithImpl<_UpdateUsernameEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateUsernameEvent&&(identical(other.username, username) || other.username == username));
}


@override
int get hashCode => Object.hash(runtimeType,username);

@override
String toString() {
  return 'SettingsBlocEvent.updateUsername(username: $username)';
}


}

/// @nodoc
abstract mixin class _$UpdateUsernameEventCopyWith<$Res> implements $SettingsBlocEventCopyWith<$Res> {
  factory _$UpdateUsernameEventCopyWith(_UpdateUsernameEvent value, $Res Function(_UpdateUsernameEvent) _then) = __$UpdateUsernameEventCopyWithImpl;
@useResult
$Res call({
 String username
});




}
/// @nodoc
class __$UpdateUsernameEventCopyWithImpl<$Res>
    implements _$UpdateUsernameEventCopyWith<$Res> {
  __$UpdateUsernameEventCopyWithImpl(this._self, this._then);

  final _UpdateUsernameEvent _self;
  final $Res Function(_UpdateUsernameEvent) _then;

/// Create a copy of SettingsBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? username = null,}) {
  return _then(_UpdateUsernameEvent(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$SettingsBlocState {

 Settings get settings; AppConfig? get appConfig;
/// Create a copy of SettingsBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsBlocStateCopyWith<SettingsBlocState> get copyWith => _$SettingsBlocStateCopyWithImpl<SettingsBlocState>(this as SettingsBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SettingsBlocState&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig));
}


@override
int get hashCode => Object.hash(runtimeType,settings,appConfig);

@override
String toString() {
  return 'SettingsBlocState(settings: $settings, appConfig: $appConfig)';
}


}

/// @nodoc
abstract mixin class $SettingsBlocStateCopyWith<$Res>  {
  factory $SettingsBlocStateCopyWith(SettingsBlocState value, $Res Function(SettingsBlocState) _then) = _$SettingsBlocStateCopyWithImpl;
@useResult
$Res call({
 Settings settings, AppConfig? appConfig
});


$SettingsCopyWith<$Res> get settings;

}
/// @nodoc
class _$SettingsBlocStateCopyWithImpl<$Res>
    implements $SettingsBlocStateCopyWith<$Res> {
  _$SettingsBlocStateCopyWithImpl(this._self, this._then);

  final SettingsBlocState _self;
  final $Res Function(SettingsBlocState) _then;

/// Create a copy of SettingsBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? settings = null,Object? appConfig = freezed,}) {
  return _then(_self.copyWith(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Settings,appConfig: freezed == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig?,
  ));
}
/// Create a copy of SettingsBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettingsCopyWith<$Res> get settings {
  
  return $SettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}


/// Adds pattern-matching-related methods to [SettingsBlocState].
extension SettingsBlocStatePatterns on SettingsBlocState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SettingsBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SettingsBlocState() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SettingsBlocState value)  $default,){
final _that = this;
switch (_that) {
case _SettingsBlocState():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SettingsBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _SettingsBlocState() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Settings settings,  AppConfig? appConfig)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SettingsBlocState() when $default != null:
return $default(_that.settings,_that.appConfig);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Settings settings,  AppConfig? appConfig)  $default,) {final _that = this;
switch (_that) {
case _SettingsBlocState():
return $default(_that.settings,_that.appConfig);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Settings settings,  AppConfig? appConfig)?  $default,) {final _that = this;
switch (_that) {
case _SettingsBlocState() when $default != null:
return $default(_that.settings,_that.appConfig);case _:
  return null;

}
}

}

/// @nodoc


class _SettingsBlocState implements SettingsBlocState {
  const _SettingsBlocState({required this.settings, this.appConfig});
  

@override final  Settings settings;
@override final  AppConfig? appConfig;

/// Create a copy of SettingsBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsBlocStateCopyWith<_SettingsBlocState> get copyWith => __$SettingsBlocStateCopyWithImpl<_SettingsBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SettingsBlocState&&(identical(other.settings, settings) || other.settings == settings)&&(identical(other.appConfig, appConfig) || other.appConfig == appConfig));
}


@override
int get hashCode => Object.hash(runtimeType,settings,appConfig);

@override
String toString() {
  return 'SettingsBlocState(settings: $settings, appConfig: $appConfig)';
}


}

/// @nodoc
abstract mixin class _$SettingsBlocStateCopyWith<$Res> implements $SettingsBlocStateCopyWith<$Res> {
  factory _$SettingsBlocStateCopyWith(_SettingsBlocState value, $Res Function(_SettingsBlocState) _then) = __$SettingsBlocStateCopyWithImpl;
@override @useResult
$Res call({
 Settings settings, AppConfig? appConfig
});


@override $SettingsCopyWith<$Res> get settings;

}
/// @nodoc
class __$SettingsBlocStateCopyWithImpl<$Res>
    implements _$SettingsBlocStateCopyWith<$Res> {
  __$SettingsBlocStateCopyWithImpl(this._self, this._then);

  final _SettingsBlocState _self;
  final $Res Function(_SettingsBlocState) _then;

/// Create a copy of SettingsBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? settings = null,Object? appConfig = freezed,}) {
  return _then(_SettingsBlocState(
settings: null == settings ? _self.settings : settings // ignore: cast_nullable_to_non_nullable
as Settings,appConfig: freezed == appConfig ? _self.appConfig : appConfig // ignore: cast_nullable_to_non_nullable
as AppConfig?,
  ));
}

/// Create a copy of SettingsBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SettingsCopyWith<$Res> get settings {
  
  return $SettingsCopyWith<$Res>(_self.settings, (value) {
    return _then(_self.copyWith(settings: value));
  });
}
}

// dart format on
