// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_level.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserLevel {

 int get level; int get totalExp; int get currentLevelExp; int get nextLevelExp;
/// Create a copy of UserLevel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserLevelCopyWith<UserLevel> get copyWith => _$UserLevelCopyWithImpl<UserLevel>(this as UserLevel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserLevel&&(identical(other.level, level) || other.level == level)&&(identical(other.totalExp, totalExp) || other.totalExp == totalExp)&&(identical(other.currentLevelExp, currentLevelExp) || other.currentLevelExp == currentLevelExp)&&(identical(other.nextLevelExp, nextLevelExp) || other.nextLevelExp == nextLevelExp));
}


@override
int get hashCode => Object.hash(runtimeType,level,totalExp,currentLevelExp,nextLevelExp);

@override
String toString() {
  return 'UserLevel(level: $level, totalExp: $totalExp, currentLevelExp: $currentLevelExp, nextLevelExp: $nextLevelExp)';
}


}

/// @nodoc
abstract mixin class $UserLevelCopyWith<$Res>  {
  factory $UserLevelCopyWith(UserLevel value, $Res Function(UserLevel) _then) = _$UserLevelCopyWithImpl;
@useResult
$Res call({
 int level, int totalExp, int currentLevelExp, int nextLevelExp
});




}
/// @nodoc
class _$UserLevelCopyWithImpl<$Res>
    implements $UserLevelCopyWith<$Res> {
  _$UserLevelCopyWithImpl(this._self, this._then);

  final UserLevel _self;
  final $Res Function(UserLevel) _then;

/// Create a copy of UserLevel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? level = null,Object? totalExp = null,Object? currentLevelExp = null,Object? nextLevelExp = null,}) {
  return _then(_self.copyWith(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,totalExp: null == totalExp ? _self.totalExp : totalExp // ignore: cast_nullable_to_non_nullable
as int,currentLevelExp: null == currentLevelExp ? _self.currentLevelExp : currentLevelExp // ignore: cast_nullable_to_non_nullable
as int,nextLevelExp: null == nextLevelExp ? _self.nextLevelExp : nextLevelExp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [UserLevel].
extension UserLevelPatterns on UserLevel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserLevel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserLevel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserLevel value)  $default,){
final _that = this;
switch (_that) {
case _UserLevel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserLevel value)?  $default,){
final _that = this;
switch (_that) {
case _UserLevel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int level,  int totalExp,  int currentLevelExp,  int nextLevelExp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserLevel() when $default != null:
return $default(_that.level,_that.totalExp,_that.currentLevelExp,_that.nextLevelExp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int level,  int totalExp,  int currentLevelExp,  int nextLevelExp)  $default,) {final _that = this;
switch (_that) {
case _UserLevel():
return $default(_that.level,_that.totalExp,_that.currentLevelExp,_that.nextLevelExp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int level,  int totalExp,  int currentLevelExp,  int nextLevelExp)?  $default,) {final _that = this;
switch (_that) {
case _UserLevel() when $default != null:
return $default(_that.level,_that.totalExp,_that.currentLevelExp,_that.nextLevelExp);case _:
  return null;

}
}

}

/// @nodoc


class _UserLevel implements UserLevel {
  const _UserLevel({required this.level, required this.totalExp, required this.currentLevelExp, required this.nextLevelExp});
  

@override final  int level;
@override final  int totalExp;
@override final  int currentLevelExp;
@override final  int nextLevelExp;

/// Create a copy of UserLevel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserLevelCopyWith<_UserLevel> get copyWith => __$UserLevelCopyWithImpl<_UserLevel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserLevel&&(identical(other.level, level) || other.level == level)&&(identical(other.totalExp, totalExp) || other.totalExp == totalExp)&&(identical(other.currentLevelExp, currentLevelExp) || other.currentLevelExp == currentLevelExp)&&(identical(other.nextLevelExp, nextLevelExp) || other.nextLevelExp == nextLevelExp));
}


@override
int get hashCode => Object.hash(runtimeType,level,totalExp,currentLevelExp,nextLevelExp);

@override
String toString() {
  return 'UserLevel(level: $level, totalExp: $totalExp, currentLevelExp: $currentLevelExp, nextLevelExp: $nextLevelExp)';
}


}

/// @nodoc
abstract mixin class _$UserLevelCopyWith<$Res> implements $UserLevelCopyWith<$Res> {
  factory _$UserLevelCopyWith(_UserLevel value, $Res Function(_UserLevel) _then) = __$UserLevelCopyWithImpl;
@override @useResult
$Res call({
 int level, int totalExp, int currentLevelExp, int nextLevelExp
});




}
/// @nodoc
class __$UserLevelCopyWithImpl<$Res>
    implements _$UserLevelCopyWith<$Res> {
  __$UserLevelCopyWithImpl(this._self, this._then);

  final _UserLevel _self;
  final $Res Function(_UserLevel) _then;

/// Create a copy of UserLevel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? level = null,Object? totalExp = null,Object? currentLevelExp = null,Object? nextLevelExp = null,}) {
  return _then(_UserLevel(
level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,totalExp: null == totalExp ? _self.totalExp : totalExp // ignore: cast_nullable_to_non_nullable
as int,currentLevelExp: null == currentLevelExp ? _self.currentLevelExp : currentLevelExp // ignore: cast_nullable_to_non_nullable
as int,nextLevelExp: null == nextLevelExp ? _self.nextLevelExp : nextLevelExp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
