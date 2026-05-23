// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complete_key_transfer_usecase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CompleteKeyTransferParams {

 KeyTransferPayload get payload; String get pin; EventKeyTransferMethod get method;
/// Create a copy of CompleteKeyTransferParams
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompleteKeyTransferParamsCopyWith<CompleteKeyTransferParams> get copyWith => _$CompleteKeyTransferParamsCopyWithImpl<CompleteKeyTransferParams>(this as CompleteKeyTransferParams, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CompleteKeyTransferParams&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.method, method) || other.method == method));
}


@override
int get hashCode => Object.hash(runtimeType,payload,pin,method);

@override
String toString() {
  return 'CompleteKeyTransferParams(payload: $payload, pin: $pin, method: $method)';
}


}

/// @nodoc
abstract mixin class $CompleteKeyTransferParamsCopyWith<$Res>  {
  factory $CompleteKeyTransferParamsCopyWith(CompleteKeyTransferParams value, $Res Function(CompleteKeyTransferParams) _then) = _$CompleteKeyTransferParamsCopyWithImpl;
@useResult
$Res call({
 KeyTransferPayload payload, String pin, EventKeyTransferMethod method
});


$KeyTransferPayloadCopyWith<$Res> get payload;

}
/// @nodoc
class _$CompleteKeyTransferParamsCopyWithImpl<$Res>
    implements $CompleteKeyTransferParamsCopyWith<$Res> {
  _$CompleteKeyTransferParamsCopyWithImpl(this._self, this._then);

  final CompleteKeyTransferParams _self;
  final $Res Function(CompleteKeyTransferParams) _then;

/// Create a copy of CompleteKeyTransferParams
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? payload = null,Object? pin = null,Object? method = null,}) {
  return _then(_self.copyWith(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as KeyTransferPayload,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as EventKeyTransferMethod,
  ));
}
/// Create a copy of CompleteKeyTransferParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KeyTransferPayloadCopyWith<$Res> get payload {
  
  return $KeyTransferPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}
}


/// Adds pattern-matching-related methods to [CompleteKeyTransferParams].
extension CompleteKeyTransferParamsPatterns on CompleteKeyTransferParams {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CompleteKeyTransferParams value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CompleteKeyTransferParams() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CompleteKeyTransferParams value)  $default,){
final _that = this;
switch (_that) {
case _CompleteKeyTransferParams():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CompleteKeyTransferParams value)?  $default,){
final _that = this;
switch (_that) {
case _CompleteKeyTransferParams() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( KeyTransferPayload payload,  String pin,  EventKeyTransferMethod method)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CompleteKeyTransferParams() when $default != null:
return $default(_that.payload,_that.pin,_that.method);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( KeyTransferPayload payload,  String pin,  EventKeyTransferMethod method)  $default,) {final _that = this;
switch (_that) {
case _CompleteKeyTransferParams():
return $default(_that.payload,_that.pin,_that.method);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( KeyTransferPayload payload,  String pin,  EventKeyTransferMethod method)?  $default,) {final _that = this;
switch (_that) {
case _CompleteKeyTransferParams() when $default != null:
return $default(_that.payload,_that.pin,_that.method);case _:
  return null;

}
}

}

/// @nodoc


class _CompleteKeyTransferParams implements CompleteKeyTransferParams {
  const _CompleteKeyTransferParams({required this.payload, required this.pin, required this.method});
  

@override final  KeyTransferPayload payload;
@override final  String pin;
@override final  EventKeyTransferMethod method;

/// Create a copy of CompleteKeyTransferParams
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CompleteKeyTransferParamsCopyWith<_CompleteKeyTransferParams> get copyWith => __$CompleteKeyTransferParamsCopyWithImpl<_CompleteKeyTransferParams>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CompleteKeyTransferParams&&(identical(other.payload, payload) || other.payload == payload)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.method, method) || other.method == method));
}


@override
int get hashCode => Object.hash(runtimeType,payload,pin,method);

@override
String toString() {
  return 'CompleteKeyTransferParams(payload: $payload, pin: $pin, method: $method)';
}


}

/// @nodoc
abstract mixin class _$CompleteKeyTransferParamsCopyWith<$Res> implements $CompleteKeyTransferParamsCopyWith<$Res> {
  factory _$CompleteKeyTransferParamsCopyWith(_CompleteKeyTransferParams value, $Res Function(_CompleteKeyTransferParams) _then) = __$CompleteKeyTransferParamsCopyWithImpl;
@override @useResult
$Res call({
 KeyTransferPayload payload, String pin, EventKeyTransferMethod method
});


@override $KeyTransferPayloadCopyWith<$Res> get payload;

}
/// @nodoc
class __$CompleteKeyTransferParamsCopyWithImpl<$Res>
    implements _$CompleteKeyTransferParamsCopyWith<$Res> {
  __$CompleteKeyTransferParamsCopyWithImpl(this._self, this._then);

  final _CompleteKeyTransferParams _self;
  final $Res Function(_CompleteKeyTransferParams) _then;

/// Create a copy of CompleteKeyTransferParams
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? payload = null,Object? pin = null,Object? method = null,}) {
  return _then(_CompleteKeyTransferParams(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as KeyTransferPayload,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,method: null == method ? _self.method : method // ignore: cast_nullable_to_non_nullable
as EventKeyTransferMethod,
  ));
}

/// Create a copy of CompleteKeyTransferParams
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KeyTransferPayloadCopyWith<$Res> get payload {
  
  return $KeyTransferPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}
}

// dart format on
