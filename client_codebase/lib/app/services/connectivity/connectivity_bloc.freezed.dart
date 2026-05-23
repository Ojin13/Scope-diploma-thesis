// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'connectivity_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConnectivityBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectivityBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConnectivityBlocEvent()';
}


}

/// @nodoc
class $ConnectivityBlocEventCopyWith<$Res>  {
$ConnectivityBlocEventCopyWith(ConnectivityBlocEvent _, $Res Function(ConnectivityBlocEvent) __);
}


/// Adds pattern-matching-related methods to [ConnectivityBlocEvent].
extension ConnectivityBlocEventPatterns on ConnectivityBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _WatchConnectivityEvent value)?  watchConnectivity,TResult Function( _CheckConnectivityEvent value)?  checkConnectivity,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WatchConnectivityEvent() when watchConnectivity != null:
return watchConnectivity(_that);case _CheckConnectivityEvent() when checkConnectivity != null:
return checkConnectivity(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _WatchConnectivityEvent value)  watchConnectivity,required TResult Function( _CheckConnectivityEvent value)  checkConnectivity,}){
final _that = this;
switch (_that) {
case _WatchConnectivityEvent():
return watchConnectivity(_that);case _CheckConnectivityEvent():
return checkConnectivity(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _WatchConnectivityEvent value)?  watchConnectivity,TResult? Function( _CheckConnectivityEvent value)?  checkConnectivity,}){
final _that = this;
switch (_that) {
case _WatchConnectivityEvent() when watchConnectivity != null:
return watchConnectivity(_that);case _CheckConnectivityEvent() when checkConnectivity != null:
return checkConnectivity(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  watchConnectivity,TResult Function()?  checkConnectivity,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WatchConnectivityEvent() when watchConnectivity != null:
return watchConnectivity();case _CheckConnectivityEvent() when checkConnectivity != null:
return checkConnectivity();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  watchConnectivity,required TResult Function()  checkConnectivity,}) {final _that = this;
switch (_that) {
case _WatchConnectivityEvent():
return watchConnectivity();case _CheckConnectivityEvent():
return checkConnectivity();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  watchConnectivity,TResult? Function()?  checkConnectivity,}) {final _that = this;
switch (_that) {
case _WatchConnectivityEvent() when watchConnectivity != null:
return watchConnectivity();case _CheckConnectivityEvent() when checkConnectivity != null:
return checkConnectivity();case _:
  return null;

}
}

}

/// @nodoc


class _WatchConnectivityEvent implements ConnectivityBlocEvent {
  const _WatchConnectivityEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _WatchConnectivityEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConnectivityBlocEvent.watchConnectivity()';
}


}




/// @nodoc


class _CheckConnectivityEvent implements ConnectivityBlocEvent {
  const _CheckConnectivityEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CheckConnectivityEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ConnectivityBlocEvent.checkConnectivity()';
}


}




/// @nodoc
mixin _$ConnectivityBlocState {

 bool get isConnected;
/// Create a copy of ConnectivityBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConnectivityBlocStateCopyWith<ConnectivityBlocState> get copyWith => _$ConnectivityBlocStateCopyWithImpl<ConnectivityBlocState>(this as ConnectivityBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConnectivityBlocState&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected));
}


@override
int get hashCode => Object.hash(runtimeType,isConnected);

@override
String toString() {
  return 'ConnectivityBlocState(isConnected: $isConnected)';
}


}

/// @nodoc
abstract mixin class $ConnectivityBlocStateCopyWith<$Res>  {
  factory $ConnectivityBlocStateCopyWith(ConnectivityBlocState value, $Res Function(ConnectivityBlocState) _then) = _$ConnectivityBlocStateCopyWithImpl;
@useResult
$Res call({
 bool isConnected
});




}
/// @nodoc
class _$ConnectivityBlocStateCopyWithImpl<$Res>
    implements $ConnectivityBlocStateCopyWith<$Res> {
  _$ConnectivityBlocStateCopyWithImpl(this._self, this._then);

  final ConnectivityBlocState _self;
  final $Res Function(ConnectivityBlocState) _then;

/// Create a copy of ConnectivityBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? isConnected = null,}) {
  return _then(_self.copyWith(
isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ConnectivityBlocState].
extension ConnectivityBlocStatePatterns on ConnectivityBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConnectivityBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConnectivityBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConnectivityBlocState value)  $default,){
final _that = this;
switch (_that) {
case _ConnectivityBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConnectivityBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _ConnectivityBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool isConnected)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConnectivityBlocState() when $default != null:
return $default(_that.isConnected);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool isConnected)  $default,) {final _that = this;
switch (_that) {
case _ConnectivityBlocState():
return $default(_that.isConnected);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool isConnected)?  $default,) {final _that = this;
switch (_that) {
case _ConnectivityBlocState() when $default != null:
return $default(_that.isConnected);case _:
  return null;

}
}

}

/// @nodoc


class _ConnectivityBlocState implements ConnectivityBlocState {
  const _ConnectivityBlocState({required this.isConnected});
  

@override final  bool isConnected;

/// Create a copy of ConnectivityBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectivityBlocStateCopyWith<_ConnectivityBlocState> get copyWith => __$ConnectivityBlocStateCopyWithImpl<_ConnectivityBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectivityBlocState&&(identical(other.isConnected, isConnected) || other.isConnected == isConnected));
}


@override
int get hashCode => Object.hash(runtimeType,isConnected);

@override
String toString() {
  return 'ConnectivityBlocState(isConnected: $isConnected)';
}


}

/// @nodoc
abstract mixin class _$ConnectivityBlocStateCopyWith<$Res> implements $ConnectivityBlocStateCopyWith<$Res> {
  factory _$ConnectivityBlocStateCopyWith(_ConnectivityBlocState value, $Res Function(_ConnectivityBlocState) _then) = __$ConnectivityBlocStateCopyWithImpl;
@override @useResult
$Res call({
 bool isConnected
});




}
/// @nodoc
class __$ConnectivityBlocStateCopyWithImpl<$Res>
    implements _$ConnectivityBlocStateCopyWith<$Res> {
  __$ConnectivityBlocStateCopyWithImpl(this._self, this._then);

  final _ConnectivityBlocState _self;
  final $Res Function(_ConnectivityBlocState) _then;

/// Create a copy of ConnectivityBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? isConnected = null,}) {
  return _then(_ConnectivityBlocState(
isConnected: null == isConnected ? _self.isConnected : isConnected // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
