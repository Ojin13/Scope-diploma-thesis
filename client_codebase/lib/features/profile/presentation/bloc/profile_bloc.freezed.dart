// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileBlocEvent()';
}


}

/// @nodoc
class $ProfileBlocEventCopyWith<$Res>  {
$ProfileBlocEventCopyWith(ProfileBlocEvent _, $Res Function(ProfileBlocEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileBlocEvent].
extension ProfileBlocEventPatterns on ProfileBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UploadImageEvent value)?  uploadImage,TResult Function( _WatchStatsEvent value)?  watchStats,TResult Function( _WatchUserLevelEvent value)?  watchUserLevel,TResult Function( _UpdateUsernameEvent value)?  updateUsername,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UploadImageEvent() when uploadImage != null:
return uploadImage(_that);case _WatchStatsEvent() when watchStats != null:
return watchStats(_that);case _WatchUserLevelEvent() when watchUserLevel != null:
return watchUserLevel(_that);case _UpdateUsernameEvent() when updateUsername != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UploadImageEvent value)  uploadImage,required TResult Function( _WatchStatsEvent value)  watchStats,required TResult Function( _WatchUserLevelEvent value)  watchUserLevel,required TResult Function( _UpdateUsernameEvent value)  updateUsername,}){
final _that = this;
switch (_that) {
case _UploadImageEvent():
return uploadImage(_that);case _WatchStatsEvent():
return watchStats(_that);case _WatchUserLevelEvent():
return watchUserLevel(_that);case _UpdateUsernameEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UploadImageEvent value)?  uploadImage,TResult? Function( _WatchStatsEvent value)?  watchStats,TResult? Function( _WatchUserLevelEvent value)?  watchUserLevel,TResult? Function( _UpdateUsernameEvent value)?  updateUsername,}){
final _that = this;
switch (_that) {
case _UploadImageEvent() when uploadImage != null:
return uploadImage(_that);case _WatchStatsEvent() when watchStats != null:
return watchStats(_that);case _WatchUserLevelEvent() when watchUserLevel != null:
return watchUserLevel(_that);case _UpdateUsernameEvent() when updateUsername != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( Uint8List imageData,  String contentType)?  uploadImage,TResult Function()?  watchStats,TResult Function()?  watchUserLevel,TResult Function( String username)?  updateUsername,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UploadImageEvent() when uploadImage != null:
return uploadImage(_that.imageData,_that.contentType);case _WatchStatsEvent() when watchStats != null:
return watchStats();case _WatchUserLevelEvent() when watchUserLevel != null:
return watchUserLevel();case _UpdateUsernameEvent() when updateUsername != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( Uint8List imageData,  String contentType)  uploadImage,required TResult Function()  watchStats,required TResult Function()  watchUserLevel,required TResult Function( String username)  updateUsername,}) {final _that = this;
switch (_that) {
case _UploadImageEvent():
return uploadImage(_that.imageData,_that.contentType);case _WatchStatsEvent():
return watchStats();case _WatchUserLevelEvent():
return watchUserLevel();case _UpdateUsernameEvent():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( Uint8List imageData,  String contentType)?  uploadImage,TResult? Function()?  watchStats,TResult? Function()?  watchUserLevel,TResult? Function( String username)?  updateUsername,}) {final _that = this;
switch (_that) {
case _UploadImageEvent() when uploadImage != null:
return uploadImage(_that.imageData,_that.contentType);case _WatchStatsEvent() when watchStats != null:
return watchStats();case _WatchUserLevelEvent() when watchUserLevel != null:
return watchUserLevel();case _UpdateUsernameEvent() when updateUsername != null:
return updateUsername(_that.username);case _:
  return null;

}
}

}

/// @nodoc


class _UploadImageEvent implements ProfileBlocEvent {
  const _UploadImageEvent({required this.imageData, required this.contentType});
  

 final  Uint8List imageData;
 final  String contentType;

/// Create a copy of ProfileBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UploadImageEventCopyWith<_UploadImageEvent> get copyWith => __$UploadImageEventCopyWithImpl<_UploadImageEvent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UploadImageEvent&&const DeepCollectionEquality().equals(other.imageData, imageData)&&(identical(other.contentType, contentType) || other.contentType == contentType));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(imageData),contentType);

@override
String toString() {
  return 'ProfileBlocEvent.uploadImage(imageData: $imageData, contentType: $contentType)';
}


}

/// @nodoc
abstract mixin class _$UploadImageEventCopyWith<$Res> implements $ProfileBlocEventCopyWith<$Res> {
  factory _$UploadImageEventCopyWith(_UploadImageEvent value, $Res Function(_UploadImageEvent) _then) = __$UploadImageEventCopyWithImpl;
@useResult
$Res call({
 Uint8List imageData, String contentType
});




}
/// @nodoc
class __$UploadImageEventCopyWithImpl<$Res>
    implements _$UploadImageEventCopyWith<$Res> {
  __$UploadImageEventCopyWithImpl(this._self, this._then);

  final _UploadImageEvent _self;
  final $Res Function(_UploadImageEvent) _then;

/// Create a copy of ProfileBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? imageData = null,Object? contentType = null,}) {
  return _then(_UploadImageEvent(
imageData: null == imageData ? _self.imageData : imageData // ignore: cast_nullable_to_non_nullable
as Uint8List,contentType: null == contentType ? _self.contentType : contentType // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _WatchStatsEvent implements ProfileBlocEvent {
  const _WatchStatsEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchStatsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileBlocEvent.watchStats()';
}


}




/// @nodoc


class _WatchUserLevelEvent implements ProfileBlocEvent {
  const _WatchUserLevelEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchUserLevelEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileBlocEvent.watchUserLevel()';
}


}




/// @nodoc


class _UpdateUsernameEvent implements ProfileBlocEvent {
  const _UpdateUsernameEvent({required this.username});
  

 final  String username;

/// Create a copy of ProfileBlocEvent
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
  return 'ProfileBlocEvent.updateUsername(username: $username)';
}


}

/// @nodoc
abstract mixin class _$UpdateUsernameEventCopyWith<$Res> implements $ProfileBlocEventCopyWith<$Res> {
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

/// Create a copy of ProfileBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? username = null,}) {
  return _then(_UpdateUsernameEvent(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$ProfileBlocState {

 bool get isUploadingImage; bool get isLoadingRealLifeStats; bool get isLoadingUserLevel; RealLifeStats? get realLifeStats; UserLevel? get userLevel;
/// Create a copy of ProfileBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileBlocStateCopyWith<ProfileBlocState> get copyWith => _$ProfileBlocStateCopyWithImpl<ProfileBlocState>(this as ProfileBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileBlocState&&(identical(other.isUploadingImage, isUploadingImage) || other.isUploadingImage == isUploadingImage)&&(identical(other.isLoadingRealLifeStats, isLoadingRealLifeStats) || other.isLoadingRealLifeStats == isLoadingRealLifeStats)&&(identical(other.isLoadingUserLevel, isLoadingUserLevel) || other.isLoadingUserLevel == isLoadingUserLevel)&&(identical(other.realLifeStats, realLifeStats) || other.realLifeStats == realLifeStats)&&(identical(other.userLevel, userLevel) || other.userLevel == userLevel));
}


@override
int get hashCode => Object.hash(runtimeType,isUploadingImage,isLoadingRealLifeStats,isLoadingUserLevel,realLifeStats,userLevel);

@override
String toString() {
  return 'ProfileBlocState(isUploadingImage: $isUploadingImage, isLoadingRealLifeStats: $isLoadingRealLifeStats, isLoadingUserLevel: $isLoadingUserLevel, realLifeStats: $realLifeStats, userLevel: $userLevel)';
}


}

/// @nodoc
abstract mixin class $ProfileBlocStateCopyWith<$Res>  {
  factory $ProfileBlocStateCopyWith(ProfileBlocState value, $Res Function(ProfileBlocState) _then) = _$ProfileBlocStateCopyWithImpl;
@useResult
$Res call({
 bool isUploadingImage, bool isLoadingRealLifeStats, bool isLoadingUserLevel, RealLifeStats? realLifeStats, UserLevel? userLevel
});


$RealLifeStatsCopyWith<$Res>? get realLifeStats;$UserLevelCopyWith<$Res>? get userLevel;

}
/// @nodoc
class _$ProfileBlocStateCopyWithImpl<$Res>
    implements $ProfileBlocStateCopyWith<$Res> {
  _$ProfileBlocStateCopyWithImpl(this._self, this._then);

  final ProfileBlocState _self;
  final $Res Function(ProfileBlocState) _then;

/// Create a copy of ProfileBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isUploadingImage = null,Object? isLoadingRealLifeStats = null,Object? isLoadingUserLevel = null,Object? realLifeStats = freezed,Object? userLevel = freezed,}) {
  return _then(_self.copyWith(
isUploadingImage: null == isUploadingImage ? _self.isUploadingImage : isUploadingImage // ignore: cast_nullable_to_non_nullable
as bool,isLoadingRealLifeStats: null == isLoadingRealLifeStats ? _self.isLoadingRealLifeStats : isLoadingRealLifeStats // ignore: cast_nullable_to_non_nullable
as bool,isLoadingUserLevel: null == isLoadingUserLevel ? _self.isLoadingUserLevel : isLoadingUserLevel // ignore: cast_nullable_to_non_nullable
as bool,realLifeStats: freezed == realLifeStats ? _self.realLifeStats : realLifeStats // ignore: cast_nullable_to_non_nullable
as RealLifeStats?,userLevel: freezed == userLevel ? _self.userLevel : userLevel // ignore: cast_nullable_to_non_nullable
as UserLevel?,
  ));
}
/// Create a copy of ProfileBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RealLifeStatsCopyWith<$Res>? get realLifeStats {
    if (_self.realLifeStats == null) {
    return null;
  }

  return $RealLifeStatsCopyWith<$Res>(_self.realLifeStats!, (value) {
    return _then(_self.copyWith(realLifeStats: value));
  });
}/// Create a copy of ProfileBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserLevelCopyWith<$Res>? get userLevel {
    if (_self.userLevel == null) {
    return null;
  }

  return $UserLevelCopyWith<$Res>(_self.userLevel!, (value) {
    return _then(_self.copyWith(userLevel: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileBlocState].
extension ProfileBlocStatePatterns on ProfileBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileBlocState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isUploadingImage,  bool isLoadingRealLifeStats,  bool isLoadingUserLevel,  RealLifeStats? realLifeStats,  UserLevel? userLevel)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileBlocState() when $default != null:
return $default(_that.isUploadingImage,_that.isLoadingRealLifeStats,_that.isLoadingUserLevel,_that.realLifeStats,_that.userLevel);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isUploadingImage,  bool isLoadingRealLifeStats,  bool isLoadingUserLevel,  RealLifeStats? realLifeStats,  UserLevel? userLevel)  $default,) {final _that = this;
switch (_that) {
case _ProfileBlocState():
return $default(_that.isUploadingImage,_that.isLoadingRealLifeStats,_that.isLoadingUserLevel,_that.realLifeStats,_that.userLevel);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isUploadingImage,  bool isLoadingRealLifeStats,  bool isLoadingUserLevel,  RealLifeStats? realLifeStats,  UserLevel? userLevel)?  $default,) {final _that = this;
switch (_that) {
case _ProfileBlocState() when $default != null:
return $default(_that.isUploadingImage,_that.isLoadingRealLifeStats,_that.isLoadingUserLevel,_that.realLifeStats,_that.userLevel);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileBlocState implements ProfileBlocState {
  const _ProfileBlocState({this.isUploadingImage = false, this.isLoadingRealLifeStats = false, this.isLoadingUserLevel = true, this.realLifeStats, this.userLevel});
  

@override@JsonKey() final  bool isUploadingImage;
@override@JsonKey() final  bool isLoadingRealLifeStats;
@override@JsonKey() final  bool isLoadingUserLevel;
@override final  RealLifeStats? realLifeStats;
@override final  UserLevel? userLevel;

/// Create a copy of ProfileBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileBlocStateCopyWith<_ProfileBlocState> get copyWith => __$ProfileBlocStateCopyWithImpl<_ProfileBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileBlocState&&(identical(other.isUploadingImage, isUploadingImage) || other.isUploadingImage == isUploadingImage)&&(identical(other.isLoadingRealLifeStats, isLoadingRealLifeStats) || other.isLoadingRealLifeStats == isLoadingRealLifeStats)&&(identical(other.isLoadingUserLevel, isLoadingUserLevel) || other.isLoadingUserLevel == isLoadingUserLevel)&&(identical(other.realLifeStats, realLifeStats) || other.realLifeStats == realLifeStats)&&(identical(other.userLevel, userLevel) || other.userLevel == userLevel));
}


@override
int get hashCode => Object.hash(runtimeType,isUploadingImage,isLoadingRealLifeStats,isLoadingUserLevel,realLifeStats,userLevel);

@override
String toString() {
  return 'ProfileBlocState(isUploadingImage: $isUploadingImage, isLoadingRealLifeStats: $isLoadingRealLifeStats, isLoadingUserLevel: $isLoadingUserLevel, realLifeStats: $realLifeStats, userLevel: $userLevel)';
}


}

/// @nodoc
abstract mixin class _$ProfileBlocStateCopyWith<$Res> implements $ProfileBlocStateCopyWith<$Res> {
  factory _$ProfileBlocStateCopyWith(_ProfileBlocState value, $Res Function(_ProfileBlocState) _then) = __$ProfileBlocStateCopyWithImpl;
@override @useResult
$Res call({
 bool isUploadingImage, bool isLoadingRealLifeStats, bool isLoadingUserLevel, RealLifeStats? realLifeStats, UserLevel? userLevel
});


@override $RealLifeStatsCopyWith<$Res>? get realLifeStats;@override $UserLevelCopyWith<$Res>? get userLevel;

}
/// @nodoc
class __$ProfileBlocStateCopyWithImpl<$Res>
    implements _$ProfileBlocStateCopyWith<$Res> {
  __$ProfileBlocStateCopyWithImpl(this._self, this._then);

  final _ProfileBlocState _self;
  final $Res Function(_ProfileBlocState) _then;

/// Create a copy of ProfileBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isUploadingImage = null,Object? isLoadingRealLifeStats = null,Object? isLoadingUserLevel = null,Object? realLifeStats = freezed,Object? userLevel = freezed,}) {
  return _then(_ProfileBlocState(
isUploadingImage: null == isUploadingImage ? _self.isUploadingImage : isUploadingImage // ignore: cast_nullable_to_non_nullable
as bool,isLoadingRealLifeStats: null == isLoadingRealLifeStats ? _self.isLoadingRealLifeStats : isLoadingRealLifeStats // ignore: cast_nullable_to_non_nullable
as bool,isLoadingUserLevel: null == isLoadingUserLevel ? _self.isLoadingUserLevel : isLoadingUserLevel // ignore: cast_nullable_to_non_nullable
as bool,realLifeStats: freezed == realLifeStats ? _self.realLifeStats : realLifeStats // ignore: cast_nullable_to_non_nullable
as RealLifeStats?,userLevel: freezed == userLevel ? _self.userLevel : userLevel // ignore: cast_nullable_to_non_nullable
as UserLevel?,
  ));
}

/// Create a copy of ProfileBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RealLifeStatsCopyWith<$Res>? get realLifeStats {
    if (_self.realLifeStats == null) {
    return null;
  }

  return $RealLifeStatsCopyWith<$Res>(_self.realLifeStats!, (value) {
    return _then(_self.copyWith(realLifeStats: value));
  });
}/// Create a copy of ProfileBlocState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UserLevelCopyWith<$Res>? get userLevel {
    if (_self.userLevel == null) {
    return null;
  }

  return $UserLevelCopyWith<$Res>(_self.userLevel!, (value) {
    return _then(_self.copyWith(userLevel: value));
  });
}
}

// dart format on
