// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Settings {

 ThemeMode get themeMode; DateTime get lastSyncUtc;// Nullable so we can tell apart "not asked yet" from a real answer.
 bool? get analyticsConsent; bool get hasCompletedOnboarding; bool get habitReminderEnabled; int get habitReminderMinuteOfDay; bool get questNotificationsEnabled; bool get retrospectionRemindersEnabled; bool? get showPriorityIndicator; bool? get showDifficultyIndicator; bool? get showDeadlineIndicator; bool? get showTimePeriodIndicator;
/// Create a copy of Settings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SettingsCopyWith<Settings> get copyWith => _$SettingsCopyWithImpl<Settings>(this as Settings, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Settings&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.lastSyncUtc, lastSyncUtc) || other.lastSyncUtc == lastSyncUtc)&&(identical(other.analyticsConsent, analyticsConsent) || other.analyticsConsent == analyticsConsent)&&(identical(other.hasCompletedOnboarding, hasCompletedOnboarding) || other.hasCompletedOnboarding == hasCompletedOnboarding)&&(identical(other.habitReminderEnabled, habitReminderEnabled) || other.habitReminderEnabled == habitReminderEnabled)&&(identical(other.habitReminderMinuteOfDay, habitReminderMinuteOfDay) || other.habitReminderMinuteOfDay == habitReminderMinuteOfDay)&&(identical(other.questNotificationsEnabled, questNotificationsEnabled) || other.questNotificationsEnabled == questNotificationsEnabled)&&(identical(other.retrospectionRemindersEnabled, retrospectionRemindersEnabled) || other.retrospectionRemindersEnabled == retrospectionRemindersEnabled)&&(identical(other.showPriorityIndicator, showPriorityIndicator) || other.showPriorityIndicator == showPriorityIndicator)&&(identical(other.showDifficultyIndicator, showDifficultyIndicator) || other.showDifficultyIndicator == showDifficultyIndicator)&&(identical(other.showDeadlineIndicator, showDeadlineIndicator) || other.showDeadlineIndicator == showDeadlineIndicator)&&(identical(other.showTimePeriodIndicator, showTimePeriodIndicator) || other.showTimePeriodIndicator == showTimePeriodIndicator));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode,lastSyncUtc,analyticsConsent,hasCompletedOnboarding,habitReminderEnabled,habitReminderMinuteOfDay,questNotificationsEnabled,retrospectionRemindersEnabled,showPriorityIndicator,showDifficultyIndicator,showDeadlineIndicator,showTimePeriodIndicator);

@override
String toString() {
  return 'Settings(themeMode: $themeMode, lastSyncUtc: $lastSyncUtc, analyticsConsent: $analyticsConsent, hasCompletedOnboarding: $hasCompletedOnboarding, habitReminderEnabled: $habitReminderEnabled, habitReminderMinuteOfDay: $habitReminderMinuteOfDay, questNotificationsEnabled: $questNotificationsEnabled, retrospectionRemindersEnabled: $retrospectionRemindersEnabled, showPriorityIndicator: $showPriorityIndicator, showDifficultyIndicator: $showDifficultyIndicator, showDeadlineIndicator: $showDeadlineIndicator, showTimePeriodIndicator: $showTimePeriodIndicator)';
}


}

/// @nodoc
abstract mixin class $SettingsCopyWith<$Res>  {
  factory $SettingsCopyWith(Settings value, $Res Function(Settings) _then) = _$SettingsCopyWithImpl;
@useResult
$Res call({
 ThemeMode themeMode, DateTime lastSyncUtc, bool? analyticsConsent, bool hasCompletedOnboarding, bool habitReminderEnabled, int habitReminderMinuteOfDay, bool questNotificationsEnabled, bool retrospectionRemindersEnabled, bool? showPriorityIndicator, bool? showDifficultyIndicator, bool? showDeadlineIndicator, bool? showTimePeriodIndicator
});




}
/// @nodoc
class _$SettingsCopyWithImpl<$Res>
    implements $SettingsCopyWith<$Res> {
  _$SettingsCopyWithImpl(this._self, this._then);

  final Settings _self;
  final $Res Function(Settings) _then;

/// Create a copy of Settings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? themeMode = null,Object? lastSyncUtc = null,Object? analyticsConsent = freezed,Object? hasCompletedOnboarding = null,Object? habitReminderEnabled = null,Object? habitReminderMinuteOfDay = null,Object? questNotificationsEnabled = null,Object? retrospectionRemindersEnabled = null,Object? showPriorityIndicator = freezed,Object? showDifficultyIndicator = freezed,Object? showDeadlineIndicator = freezed,Object? showTimePeriodIndicator = freezed,}) {
  return _then(_self.copyWith(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,lastSyncUtc: null == lastSyncUtc ? _self.lastSyncUtc : lastSyncUtc // ignore: cast_nullable_to_non_nullable
as DateTime,analyticsConsent: freezed == analyticsConsent ? _self.analyticsConsent : analyticsConsent // ignore: cast_nullable_to_non_nullable
as bool?,hasCompletedOnboarding: null == hasCompletedOnboarding ? _self.hasCompletedOnboarding : hasCompletedOnboarding // ignore: cast_nullable_to_non_nullable
as bool,habitReminderEnabled: null == habitReminderEnabled ? _self.habitReminderEnabled : habitReminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,habitReminderMinuteOfDay: null == habitReminderMinuteOfDay ? _self.habitReminderMinuteOfDay : habitReminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int,questNotificationsEnabled: null == questNotificationsEnabled ? _self.questNotificationsEnabled : questNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,retrospectionRemindersEnabled: null == retrospectionRemindersEnabled ? _self.retrospectionRemindersEnabled : retrospectionRemindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,showPriorityIndicator: freezed == showPriorityIndicator ? _self.showPriorityIndicator : showPriorityIndicator // ignore: cast_nullable_to_non_nullable
as bool?,showDifficultyIndicator: freezed == showDifficultyIndicator ? _self.showDifficultyIndicator : showDifficultyIndicator // ignore: cast_nullable_to_non_nullable
as bool?,showDeadlineIndicator: freezed == showDeadlineIndicator ? _self.showDeadlineIndicator : showDeadlineIndicator // ignore: cast_nullable_to_non_nullable
as bool?,showTimePeriodIndicator: freezed == showTimePeriodIndicator ? _self.showTimePeriodIndicator : showTimePeriodIndicator // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [Settings].
extension SettingsPatterns on Settings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Settings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Settings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Settings value)  $default,){
final _that = this;
switch (_that) {
case _Settings():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Settings value)?  $default,){
final _that = this;
switch (_that) {
case _Settings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ThemeMode themeMode,  DateTime lastSyncUtc,  bool? analyticsConsent,  bool hasCompletedOnboarding,  bool habitReminderEnabled,  int habitReminderMinuteOfDay,  bool questNotificationsEnabled,  bool retrospectionRemindersEnabled,  bool? showPriorityIndicator,  bool? showDifficultyIndicator,  bool? showDeadlineIndicator,  bool? showTimePeriodIndicator)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Settings() when $default != null:
return $default(_that.themeMode,_that.lastSyncUtc,_that.analyticsConsent,_that.hasCompletedOnboarding,_that.habitReminderEnabled,_that.habitReminderMinuteOfDay,_that.questNotificationsEnabled,_that.retrospectionRemindersEnabled,_that.showPriorityIndicator,_that.showDifficultyIndicator,_that.showDeadlineIndicator,_that.showTimePeriodIndicator);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ThemeMode themeMode,  DateTime lastSyncUtc,  bool? analyticsConsent,  bool hasCompletedOnboarding,  bool habitReminderEnabled,  int habitReminderMinuteOfDay,  bool questNotificationsEnabled,  bool retrospectionRemindersEnabled,  bool? showPriorityIndicator,  bool? showDifficultyIndicator,  bool? showDeadlineIndicator,  bool? showTimePeriodIndicator)  $default,) {final _that = this;
switch (_that) {
case _Settings():
return $default(_that.themeMode,_that.lastSyncUtc,_that.analyticsConsent,_that.hasCompletedOnboarding,_that.habitReminderEnabled,_that.habitReminderMinuteOfDay,_that.questNotificationsEnabled,_that.retrospectionRemindersEnabled,_that.showPriorityIndicator,_that.showDifficultyIndicator,_that.showDeadlineIndicator,_that.showTimePeriodIndicator);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ThemeMode themeMode,  DateTime lastSyncUtc,  bool? analyticsConsent,  bool hasCompletedOnboarding,  bool habitReminderEnabled,  int habitReminderMinuteOfDay,  bool questNotificationsEnabled,  bool retrospectionRemindersEnabled,  bool? showPriorityIndicator,  bool? showDifficultyIndicator,  bool? showDeadlineIndicator,  bool? showTimePeriodIndicator)?  $default,) {final _that = this;
switch (_that) {
case _Settings() when $default != null:
return $default(_that.themeMode,_that.lastSyncUtc,_that.analyticsConsent,_that.hasCompletedOnboarding,_that.habitReminderEnabled,_that.habitReminderMinuteOfDay,_that.questNotificationsEnabled,_that.retrospectionRemindersEnabled,_that.showPriorityIndicator,_that.showDifficultyIndicator,_that.showDeadlineIndicator,_that.showTimePeriodIndicator);case _:
  return null;

}
}

}

/// @nodoc


class _Settings implements Settings {
  const _Settings({required this.themeMode, required this.lastSyncUtc, this.analyticsConsent, this.hasCompletedOnboarding = false, this.habitReminderEnabled = true, this.habitReminderMinuteOfDay = 1200, this.questNotificationsEnabled = true, this.retrospectionRemindersEnabled = true, this.showPriorityIndicator, this.showDifficultyIndicator, this.showDeadlineIndicator, this.showTimePeriodIndicator});
  

@override final  ThemeMode themeMode;
@override final  DateTime lastSyncUtc;
// Nullable so we can tell apart "not asked yet" from a real answer.
@override final  bool? analyticsConsent;
@override@JsonKey() final  bool hasCompletedOnboarding;
@override@JsonKey() final  bool habitReminderEnabled;
@override@JsonKey() final  int habitReminderMinuteOfDay;
@override@JsonKey() final  bool questNotificationsEnabled;
@override@JsonKey() final  bool retrospectionRemindersEnabled;
@override final  bool? showPriorityIndicator;
@override final  bool? showDifficultyIndicator;
@override final  bool? showDeadlineIndicator;
@override final  bool? showTimePeriodIndicator;

/// Create a copy of Settings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SettingsCopyWith<_Settings> get copyWith => __$SettingsCopyWithImpl<_Settings>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Settings&&(identical(other.themeMode, themeMode) || other.themeMode == themeMode)&&(identical(other.lastSyncUtc, lastSyncUtc) || other.lastSyncUtc == lastSyncUtc)&&(identical(other.analyticsConsent, analyticsConsent) || other.analyticsConsent == analyticsConsent)&&(identical(other.hasCompletedOnboarding, hasCompletedOnboarding) || other.hasCompletedOnboarding == hasCompletedOnboarding)&&(identical(other.habitReminderEnabled, habitReminderEnabled) || other.habitReminderEnabled == habitReminderEnabled)&&(identical(other.habitReminderMinuteOfDay, habitReminderMinuteOfDay) || other.habitReminderMinuteOfDay == habitReminderMinuteOfDay)&&(identical(other.questNotificationsEnabled, questNotificationsEnabled) || other.questNotificationsEnabled == questNotificationsEnabled)&&(identical(other.retrospectionRemindersEnabled, retrospectionRemindersEnabled) || other.retrospectionRemindersEnabled == retrospectionRemindersEnabled)&&(identical(other.showPriorityIndicator, showPriorityIndicator) || other.showPriorityIndicator == showPriorityIndicator)&&(identical(other.showDifficultyIndicator, showDifficultyIndicator) || other.showDifficultyIndicator == showDifficultyIndicator)&&(identical(other.showDeadlineIndicator, showDeadlineIndicator) || other.showDeadlineIndicator == showDeadlineIndicator)&&(identical(other.showTimePeriodIndicator, showTimePeriodIndicator) || other.showTimePeriodIndicator == showTimePeriodIndicator));
}


@override
int get hashCode => Object.hash(runtimeType,themeMode,lastSyncUtc,analyticsConsent,hasCompletedOnboarding,habitReminderEnabled,habitReminderMinuteOfDay,questNotificationsEnabled,retrospectionRemindersEnabled,showPriorityIndicator,showDifficultyIndicator,showDeadlineIndicator,showTimePeriodIndicator);

@override
String toString() {
  return 'Settings(themeMode: $themeMode, lastSyncUtc: $lastSyncUtc, analyticsConsent: $analyticsConsent, hasCompletedOnboarding: $hasCompletedOnboarding, habitReminderEnabled: $habitReminderEnabled, habitReminderMinuteOfDay: $habitReminderMinuteOfDay, questNotificationsEnabled: $questNotificationsEnabled, retrospectionRemindersEnabled: $retrospectionRemindersEnabled, showPriorityIndicator: $showPriorityIndicator, showDifficultyIndicator: $showDifficultyIndicator, showDeadlineIndicator: $showDeadlineIndicator, showTimePeriodIndicator: $showTimePeriodIndicator)';
}


}

/// @nodoc
abstract mixin class _$SettingsCopyWith<$Res> implements $SettingsCopyWith<$Res> {
  factory _$SettingsCopyWith(_Settings value, $Res Function(_Settings) _then) = __$SettingsCopyWithImpl;
@override @useResult
$Res call({
 ThemeMode themeMode, DateTime lastSyncUtc, bool? analyticsConsent, bool hasCompletedOnboarding, bool habitReminderEnabled, int habitReminderMinuteOfDay, bool questNotificationsEnabled, bool retrospectionRemindersEnabled, bool? showPriorityIndicator, bool? showDifficultyIndicator, bool? showDeadlineIndicator, bool? showTimePeriodIndicator
});




}
/// @nodoc
class __$SettingsCopyWithImpl<$Res>
    implements _$SettingsCopyWith<$Res> {
  __$SettingsCopyWithImpl(this._self, this._then);

  final _Settings _self;
  final $Res Function(_Settings) _then;

/// Create a copy of Settings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? themeMode = null,Object? lastSyncUtc = null,Object? analyticsConsent = freezed,Object? hasCompletedOnboarding = null,Object? habitReminderEnabled = null,Object? habitReminderMinuteOfDay = null,Object? questNotificationsEnabled = null,Object? retrospectionRemindersEnabled = null,Object? showPriorityIndicator = freezed,Object? showDifficultyIndicator = freezed,Object? showDeadlineIndicator = freezed,Object? showTimePeriodIndicator = freezed,}) {
  return _then(_Settings(
themeMode: null == themeMode ? _self.themeMode : themeMode // ignore: cast_nullable_to_non_nullable
as ThemeMode,lastSyncUtc: null == lastSyncUtc ? _self.lastSyncUtc : lastSyncUtc // ignore: cast_nullable_to_non_nullable
as DateTime,analyticsConsent: freezed == analyticsConsent ? _self.analyticsConsent : analyticsConsent // ignore: cast_nullable_to_non_nullable
as bool?,hasCompletedOnboarding: null == hasCompletedOnboarding ? _self.hasCompletedOnboarding : hasCompletedOnboarding // ignore: cast_nullable_to_non_nullable
as bool,habitReminderEnabled: null == habitReminderEnabled ? _self.habitReminderEnabled : habitReminderEnabled // ignore: cast_nullable_to_non_nullable
as bool,habitReminderMinuteOfDay: null == habitReminderMinuteOfDay ? _self.habitReminderMinuteOfDay : habitReminderMinuteOfDay // ignore: cast_nullable_to_non_nullable
as int,questNotificationsEnabled: null == questNotificationsEnabled ? _self.questNotificationsEnabled : questNotificationsEnabled // ignore: cast_nullable_to_non_nullable
as bool,retrospectionRemindersEnabled: null == retrospectionRemindersEnabled ? _self.retrospectionRemindersEnabled : retrospectionRemindersEnabled // ignore: cast_nullable_to_non_nullable
as bool,showPriorityIndicator: freezed == showPriorityIndicator ? _self.showPriorityIndicator : showPriorityIndicator // ignore: cast_nullable_to_non_nullable
as bool?,showDifficultyIndicator: freezed == showDifficultyIndicator ? _self.showDifficultyIndicator : showDifficultyIndicator // ignore: cast_nullable_to_non_nullable
as bool?,showDeadlineIndicator: freezed == showDeadlineIndicator ? _self.showDeadlineIndicator : showDeadlineIndicator // ignore: cast_nullable_to_non_nullable
as bool?,showTimePeriodIndicator: freezed == showTimePeriodIndicator ? _self.showTimePeriodIndicator : showTimePeriodIndicator // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
