// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar_class_selection_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AvatarClassSelectionState {

 AvatarClass? get selectedClass; AvatarClassSelectionStatus get status;
/// Create a copy of AvatarClassSelectionState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AvatarClassSelectionStateCopyWith<AvatarClassSelectionState> get copyWith => _$AvatarClassSelectionStateCopyWithImpl<AvatarClassSelectionState>(this as AvatarClassSelectionState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AvatarClassSelectionState&&(identical(other.selectedClass, selectedClass) || other.selectedClass == selectedClass)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,selectedClass,status);

@override
String toString() {
  return 'AvatarClassSelectionState(selectedClass: $selectedClass, status: $status)';
}


}

/// @nodoc
abstract mixin class $AvatarClassSelectionStateCopyWith<$Res>  {
  factory $AvatarClassSelectionStateCopyWith(AvatarClassSelectionState value, $Res Function(AvatarClassSelectionState) _then) = _$AvatarClassSelectionStateCopyWithImpl;
@useResult
$Res call({
 AvatarClass? selectedClass, AvatarClassSelectionStatus status
});




}
/// @nodoc
class _$AvatarClassSelectionStateCopyWithImpl<$Res>
    implements $AvatarClassSelectionStateCopyWith<$Res> {
  _$AvatarClassSelectionStateCopyWithImpl(this._self, this._then);

  final AvatarClassSelectionState _self;
  final $Res Function(AvatarClassSelectionState) _then;

/// Create a copy of AvatarClassSelectionState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedClass = freezed,Object? status = null,}) {
  return _then(_self.copyWith(
selectedClass: freezed == selectedClass ? _self.selectedClass : selectedClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AvatarClassSelectionStatus,
  ));
}

}


/// Adds pattern-matching-related methods to [AvatarClassSelectionState].
extension AvatarClassSelectionStatePatterns on AvatarClassSelectionState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AvatarClassSelectionState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AvatarClassSelectionState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AvatarClassSelectionState value)  $default,){
final _that = this;
switch (_that) {
case _AvatarClassSelectionState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AvatarClassSelectionState value)?  $default,){
final _that = this;
switch (_that) {
case _AvatarClassSelectionState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( AvatarClass? selectedClass,  AvatarClassSelectionStatus status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AvatarClassSelectionState() when $default != null:
return $default(_that.selectedClass,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( AvatarClass? selectedClass,  AvatarClassSelectionStatus status)  $default,) {final _that = this;
switch (_that) {
case _AvatarClassSelectionState():
return $default(_that.selectedClass,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( AvatarClass? selectedClass,  AvatarClassSelectionStatus status)?  $default,) {final _that = this;
switch (_that) {
case _AvatarClassSelectionState() when $default != null:
return $default(_that.selectedClass,_that.status);case _:
  return null;

}
}

}

/// @nodoc


class _AvatarClassSelectionState implements AvatarClassSelectionState {
  const _AvatarClassSelectionState({this.selectedClass, this.status = AvatarClassSelectionStatus.idle});
  

@override final  AvatarClass? selectedClass;
@override@JsonKey() final  AvatarClassSelectionStatus status;

/// Create a copy of AvatarClassSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AvatarClassSelectionStateCopyWith<_AvatarClassSelectionState> get copyWith => __$AvatarClassSelectionStateCopyWithImpl<_AvatarClassSelectionState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AvatarClassSelectionState&&(identical(other.selectedClass, selectedClass) || other.selectedClass == selectedClass)&&(identical(other.status, status) || other.status == status));
}


@override
int get hashCode => Object.hash(runtimeType,selectedClass,status);

@override
String toString() {
  return 'AvatarClassSelectionState(selectedClass: $selectedClass, status: $status)';
}


}

/// @nodoc
abstract mixin class _$AvatarClassSelectionStateCopyWith<$Res> implements $AvatarClassSelectionStateCopyWith<$Res> {
  factory _$AvatarClassSelectionStateCopyWith(_AvatarClassSelectionState value, $Res Function(_AvatarClassSelectionState) _then) = __$AvatarClassSelectionStateCopyWithImpl;
@override @useResult
$Res call({
 AvatarClass? selectedClass, AvatarClassSelectionStatus status
});




}
/// @nodoc
class __$AvatarClassSelectionStateCopyWithImpl<$Res>
    implements _$AvatarClassSelectionStateCopyWith<$Res> {
  __$AvatarClassSelectionStateCopyWithImpl(this._self, this._then);

  final _AvatarClassSelectionState _self;
  final $Res Function(_AvatarClassSelectionState) _then;

/// Create a copy of AvatarClassSelectionState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedClass = freezed,Object? status = null,}) {
  return _then(_AvatarClassSelectionState(
selectedClass: freezed == selectedClass ? _self.selectedClass : selectedClass // ignore: cast_nullable_to_non_nullable
as AvatarClass?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as AvatarClassSelectionStatus,
  ));
}


}

// dart format on
