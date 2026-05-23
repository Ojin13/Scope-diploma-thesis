// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AvatarDetailBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarDetailBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AvatarDetailBlocEvent()';
}


}

/// @nodoc
class $AvatarDetailBlocEventCopyWith<$Res>  {
$AvatarDetailBlocEventCopyWith(AvatarDetailBlocEvent _, $Res Function(AvatarDetailBlocEvent) __);
}


/// Adds pattern-matching-related methods to [AvatarDetailBlocEvent].
extension AvatarDetailBlocEventPatterns on AvatarDetailBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchAvatarEvent value)?  watchAvatar,TResult Function( _ModifyStatEvent value)?  modifyStat,TResult Function( _ApplyStatsEvent value)?  applyStats,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchAvatarEvent() when watchAvatar != null:
return watchAvatar(_that);case _ModifyStatEvent() when modifyStat != null:
return modifyStat(_that);case _ApplyStatsEvent() when applyStats != null:
return applyStats(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchAvatarEvent value)  watchAvatar,required TResult Function( _ModifyStatEvent value)  modifyStat,required TResult Function( _ApplyStatsEvent value)  applyStats,}){
final _that = this;
switch (_that) {
case _WatchAvatarEvent():
return watchAvatar(_that);case _ModifyStatEvent():
return modifyStat(_that);case _ApplyStatsEvent():
return applyStats(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchAvatarEvent value)?  watchAvatar,TResult? Function( _ModifyStatEvent value)?  modifyStat,TResult? Function( _ApplyStatsEvent value)?  applyStats,}){
final _that = this;
switch (_that) {
case _WatchAvatarEvent() when watchAvatar != null:
return watchAvatar(_that);case _ModifyStatEvent() when modifyStat != null:
return modifyStat(_that);case _ApplyStatsEvent() when applyStats != null:
return applyStats(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchAvatar,TResult Function( IdentityAttributes statType,  int delta)?  modifyStat,TResult Function()?  applyStats,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchAvatarEvent() when watchAvatar != null:
return watchAvatar();case _ModifyStatEvent() when modifyStat != null:
return modifyStat(_that.statType,_that.delta);case _ApplyStatsEvent() when applyStats != null:
return applyStats();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchAvatar,required TResult Function( IdentityAttributes statType,  int delta)  modifyStat,required TResult Function()  applyStats,}) {final _that = this;
switch (_that) {
case _WatchAvatarEvent():
return watchAvatar();case _ModifyStatEvent():
return modifyStat(_that.statType,_that.delta);case _ApplyStatsEvent():
return applyStats();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchAvatar,TResult? Function( IdentityAttributes statType,  int delta)?  modifyStat,TResult? Function()?  applyStats,}) {final _that = this;
switch (_that) {
case _WatchAvatarEvent() when watchAvatar != null:
return watchAvatar();case _ModifyStatEvent() when modifyStat != null:
return modifyStat(_that.statType,_that.delta);case _ApplyStatsEvent() when applyStats != null:
return applyStats();case _:
  return null;

}
}

}

/// @nodoc


class _WatchAvatarEvent implements AvatarDetailBlocEvent {
  const _WatchAvatarEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchAvatarEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AvatarDetailBlocEvent.watchAvatar()';
}


}




/// @nodoc


class _ModifyStatEvent implements AvatarDetailBlocEvent {
  const _ModifyStatEvent(this.statType, this.delta);
  

 final  IdentityAttributes statType;
 final  int delta;

/// Create a copy of AvatarDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModifyStatEventCopyWith<_ModifyStatEvent> get copyWith => __$ModifyStatEventCopyWithImpl<_ModifyStatEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ModifyStatEvent&&(identical(other.statType, statType) || other.statType == statType)&&(identical(other.delta, delta) || other.delta == delta));
}


@override
int get hashCode => Object.hash(runtimeType,statType,delta);

@override
String toString() {
  return 'AvatarDetailBlocEvent.modifyStat(statType: $statType, delta: $delta)';
}


}

/// @nodoc
abstract mixin class _$ModifyStatEventCopyWith<$Res> implements $AvatarDetailBlocEventCopyWith<$Res> {
  factory _$ModifyStatEventCopyWith(_ModifyStatEvent value, $Res Function(_ModifyStatEvent) _then) = __$ModifyStatEventCopyWithImpl;
@useResult
$Res call({
 IdentityAttributes statType, int delta
});




}
/// @nodoc
class __$ModifyStatEventCopyWithImpl<$Res>
    implements _$ModifyStatEventCopyWith<$Res> {
  __$ModifyStatEventCopyWithImpl(this._self, this._then);

  final _ModifyStatEvent _self;
  final $Res Function(_ModifyStatEvent) _then;

/// Create a copy of AvatarDetailBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? statType = null,Object? delta = null,}) {
  return _then(_ModifyStatEvent(
null == statType ? _self.statType : statType // ignore: cast_nullable_to_non_nullable
as IdentityAttributes,null == delta ? _self.delta : delta // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _ApplyStatsEvent implements AvatarDetailBlocEvent {
  const _ApplyStatsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ApplyStatsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AvatarDetailBlocEvent.applyStats()';
}


}




/// @nodoc
mixin _$AvatarDetailBlocState {

 AvatarDetailBlocStatus get blocStatus; AppUser? get user; int get level; int get pendingArmor; int get pendingStrength; int get pendingIntelligence; int get pendingSpeed; int get pendingLuck; int get pendingVitality;
/// Create a copy of AvatarDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarDetailBlocStateCopyWith<AvatarDetailBlocState> get copyWith => _$AvatarDetailBlocStateCopyWithImpl<AvatarDetailBlocState>(this as AvatarDetailBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarDetailBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.user, user) || other.user == user)&&(identical(other.level, level) || other.level == level)&&(identical(other.pendingArmor, pendingArmor) || other.pendingArmor == pendingArmor)&&(identical(other.pendingStrength, pendingStrength) || other.pendingStrength == pendingStrength)&&(identical(other.pendingIntelligence, pendingIntelligence) || other.pendingIntelligence == pendingIntelligence)&&(identical(other.pendingSpeed, pendingSpeed) || other.pendingSpeed == pendingSpeed)&&(identical(other.pendingLuck, pendingLuck) || other.pendingLuck == pendingLuck)&&(identical(other.pendingVitality, pendingVitality) || other.pendingVitality == pendingVitality));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,user,level,pendingArmor,pendingStrength,pendingIntelligence,pendingSpeed,pendingLuck,pendingVitality);

@override
String toString() {
  return 'AvatarDetailBlocState(blocStatus: $blocStatus, user: $user, level: $level, pendingArmor: $pendingArmor, pendingStrength: $pendingStrength, pendingIntelligence: $pendingIntelligence, pendingSpeed: $pendingSpeed, pendingLuck: $pendingLuck, pendingVitality: $pendingVitality)';
}


}

/// @nodoc
abstract mixin class $AvatarDetailBlocStateCopyWith<$Res>  {
  factory $AvatarDetailBlocStateCopyWith(AvatarDetailBlocState value, $Res Function(AvatarDetailBlocState) _then) = _$AvatarDetailBlocStateCopyWithImpl;
@useResult
$Res call({
 AvatarDetailBlocStatus blocStatus, AppUser? user, int level, int pendingArmor, int pendingStrength, int pendingIntelligence, int pendingSpeed, int pendingLuck, int pendingVitality
});


$AppUserCopyWith<$Res>? get user;

}
/// @nodoc
class _$AvatarDetailBlocStateCopyWithImpl<$Res>
    implements $AvatarDetailBlocStateCopyWith<$Res> {
  _$AvatarDetailBlocStateCopyWithImpl(this._self, this._then);

  final AvatarDetailBlocState _self;
  final $Res Function(AvatarDetailBlocState) _then;

/// Create a copy of AvatarDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? blocStatus = null,Object? user = freezed,Object? level = null,Object? pendingArmor = null,Object? pendingStrength = null,Object? pendingIntelligence = null,Object? pendingSpeed = null,Object? pendingLuck = null,Object? pendingVitality = null,}) {
  return _then(_self.copyWith(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as AvatarDetailBlocStatus,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,pendingArmor: null == pendingArmor ? _self.pendingArmor : pendingArmor // ignore: cast_nullable_to_non_nullable
as int,pendingStrength: null == pendingStrength ? _self.pendingStrength : pendingStrength // ignore: cast_nullable_to_non_nullable
as int,pendingIntelligence: null == pendingIntelligence ? _self.pendingIntelligence : pendingIntelligence // ignore: cast_nullable_to_non_nullable
as int,pendingSpeed: null == pendingSpeed ? _self.pendingSpeed : pendingSpeed // ignore: cast_nullable_to_non_nullable
as int,pendingLuck: null == pendingLuck ? _self.pendingLuck : pendingLuck // ignore: cast_nullable_to_non_nullable
as int,pendingVitality: null == pendingVitality ? _self.pendingVitality : pendingVitality // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of AvatarDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AppUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [AvatarDetailBlocState].
extension AvatarDetailBlocStatePatterns on AvatarDetailBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvatarDetailBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvatarDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvatarDetailBlocState value)  $default,){
final _that = this;
switch (_that) {
case _AvatarDetailBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvatarDetailBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _AvatarDetailBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AvatarDetailBlocStatus blocStatus,  AppUser? user,  int level,  int pendingArmor,  int pendingStrength,  int pendingIntelligence,  int pendingSpeed,  int pendingLuck,  int pendingVitality)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvatarDetailBlocState() when $default != null:
return $default(_that.blocStatus,_that.user,_that.level,_that.pendingArmor,_that.pendingStrength,_that.pendingIntelligence,_that.pendingSpeed,_that.pendingLuck,_that.pendingVitality);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AvatarDetailBlocStatus blocStatus,  AppUser? user,  int level,  int pendingArmor,  int pendingStrength,  int pendingIntelligence,  int pendingSpeed,  int pendingLuck,  int pendingVitality)  $default,) {final _that = this;
switch (_that) {
case _AvatarDetailBlocState():
return $default(_that.blocStatus,_that.user,_that.level,_that.pendingArmor,_that.pendingStrength,_that.pendingIntelligence,_that.pendingSpeed,_that.pendingLuck,_that.pendingVitality);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AvatarDetailBlocStatus blocStatus,  AppUser? user,  int level,  int pendingArmor,  int pendingStrength,  int pendingIntelligence,  int pendingSpeed,  int pendingLuck,  int pendingVitality)?  $default,) {final _that = this;
switch (_that) {
case _AvatarDetailBlocState() when $default != null:
return $default(_that.blocStatus,_that.user,_that.level,_that.pendingArmor,_that.pendingStrength,_that.pendingIntelligence,_that.pendingSpeed,_that.pendingLuck,_that.pendingVitality);case _:
  return null;

}
}

}

/// @nodoc


class _AvatarDetailBlocState implements AvatarDetailBlocState {
  const _AvatarDetailBlocState({this.blocStatus = AvatarDetailBlocStatus.loading, this.user, this.level = 1, this.pendingArmor = 0, this.pendingStrength = 0, this.pendingIntelligence = 0, this.pendingSpeed = 0, this.pendingLuck = 0, this.pendingVitality = 0});
  

@override@JsonKey() final  AvatarDetailBlocStatus blocStatus;
@override final  AppUser? user;
@override@JsonKey() final  int level;
@override@JsonKey() final  int pendingArmor;
@override@JsonKey() final  int pendingStrength;
@override@JsonKey() final  int pendingIntelligence;
@override@JsonKey() final  int pendingSpeed;
@override@JsonKey() final  int pendingLuck;
@override@JsonKey() final  int pendingVitality;

/// Create a copy of AvatarDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvatarDetailBlocStateCopyWith<_AvatarDetailBlocState> get copyWith => __$AvatarDetailBlocStateCopyWithImpl<_AvatarDetailBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvatarDetailBlocState&&(identical(other.blocStatus, blocStatus) || other.blocStatus == blocStatus)&&(identical(other.user, user) || other.user == user)&&(identical(other.level, level) || other.level == level)&&(identical(other.pendingArmor, pendingArmor) || other.pendingArmor == pendingArmor)&&(identical(other.pendingStrength, pendingStrength) || other.pendingStrength == pendingStrength)&&(identical(other.pendingIntelligence, pendingIntelligence) || other.pendingIntelligence == pendingIntelligence)&&(identical(other.pendingSpeed, pendingSpeed) || other.pendingSpeed == pendingSpeed)&&(identical(other.pendingLuck, pendingLuck) || other.pendingLuck == pendingLuck)&&(identical(other.pendingVitality, pendingVitality) || other.pendingVitality == pendingVitality));
}


@override
int get hashCode => Object.hash(runtimeType,blocStatus,user,level,pendingArmor,pendingStrength,pendingIntelligence,pendingSpeed,pendingLuck,pendingVitality);

@override
String toString() {
  return 'AvatarDetailBlocState(blocStatus: $blocStatus, user: $user, level: $level, pendingArmor: $pendingArmor, pendingStrength: $pendingStrength, pendingIntelligence: $pendingIntelligence, pendingSpeed: $pendingSpeed, pendingLuck: $pendingLuck, pendingVitality: $pendingVitality)';
}


}

/// @nodoc
abstract mixin class _$AvatarDetailBlocStateCopyWith<$Res> implements $AvatarDetailBlocStateCopyWith<$Res> {
  factory _$AvatarDetailBlocStateCopyWith(_AvatarDetailBlocState value, $Res Function(_AvatarDetailBlocState) _then) = __$AvatarDetailBlocStateCopyWithImpl;
@override @useResult
$Res call({
 AvatarDetailBlocStatus blocStatus, AppUser? user, int level, int pendingArmor, int pendingStrength, int pendingIntelligence, int pendingSpeed, int pendingLuck, int pendingVitality
});


@override $AppUserCopyWith<$Res>? get user;

}
/// @nodoc
class __$AvatarDetailBlocStateCopyWithImpl<$Res>
    implements _$AvatarDetailBlocStateCopyWith<$Res> {
  __$AvatarDetailBlocStateCopyWithImpl(this._self, this._then);

  final _AvatarDetailBlocState _self;
  final $Res Function(_AvatarDetailBlocState) _then;

/// Create a copy of AvatarDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? blocStatus = null,Object? user = freezed,Object? level = null,Object? pendingArmor = null,Object? pendingStrength = null,Object? pendingIntelligence = null,Object? pendingSpeed = null,Object? pendingLuck = null,Object? pendingVitality = null,}) {
  return _then(_AvatarDetailBlocState(
blocStatus: null == blocStatus ? _self.blocStatus : blocStatus // ignore: cast_nullable_to_non_nullable
as AvatarDetailBlocStatus,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as AppUser?,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,pendingArmor: null == pendingArmor ? _self.pendingArmor : pendingArmor // ignore: cast_nullable_to_non_nullable
as int,pendingStrength: null == pendingStrength ? _self.pendingStrength : pendingStrength // ignore: cast_nullable_to_non_nullable
as int,pendingIntelligence: null == pendingIntelligence ? _self.pendingIntelligence : pendingIntelligence // ignore: cast_nullable_to_non_nullable
as int,pendingSpeed: null == pendingSpeed ? _self.pendingSpeed : pendingSpeed // ignore: cast_nullable_to_non_nullable
as int,pendingLuck: null == pendingLuck ? _self.pendingLuck : pendingLuck // ignore: cast_nullable_to_non_nullable
as int,pendingVitality: null == pendingVitality ? _self.pendingVitality : pendingVitality // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of AvatarDetailBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $AppUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}

// dart format on
