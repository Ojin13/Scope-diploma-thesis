// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'key_transfer_qr_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KeyTransferQrData {

 String get qrContent;// 6 digits. Never leaves the device.
 String get pin; DateTime get expiresAt;
/// Create a copy of KeyTransferQrData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KeyTransferQrDataCopyWith<KeyTransferQrData> get copyWith => _$KeyTransferQrDataCopyWithImpl<KeyTransferQrData>(this as KeyTransferQrData, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyTransferQrData&&(identical(other.qrContent, qrContent) || other.qrContent == qrContent)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,qrContent,pin,expiresAt);

@override
String toString() {
  return 'KeyTransferQrData(qrContent: $qrContent, pin: $pin, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class $KeyTransferQrDataCopyWith<$Res>  {
  factory $KeyTransferQrDataCopyWith(KeyTransferQrData value, $Res Function(KeyTransferQrData) _then) = _$KeyTransferQrDataCopyWithImpl;
@useResult
$Res call({
 String qrContent, String pin, DateTime expiresAt
});




}
/// @nodoc
class _$KeyTransferQrDataCopyWithImpl<$Res>
    implements $KeyTransferQrDataCopyWith<$Res> {
  _$KeyTransferQrDataCopyWithImpl(this._self, this._then);

  final KeyTransferQrData _self;
  final $Res Function(KeyTransferQrData) _then;

/// Create a copy of KeyTransferQrData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? qrContent = null,Object? pin = null,Object? expiresAt = null,}) {
  return _then(_self.copyWith(
qrContent: null == qrContent ? _self.qrContent : qrContent // ignore: cast_nullable_to_non_nullable
as String,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [KeyTransferQrData].
extension KeyTransferQrDataPatterns on KeyTransferQrData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KeyTransferQrData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KeyTransferQrData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KeyTransferQrData value)  $default,){
final _that = this;
switch (_that) {
case _KeyTransferQrData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KeyTransferQrData value)?  $default,){
final _that = this;
switch (_that) {
case _KeyTransferQrData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String qrContent,  String pin,  DateTime expiresAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KeyTransferQrData() when $default != null:
return $default(_that.qrContent,_that.pin,_that.expiresAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String qrContent,  String pin,  DateTime expiresAt)  $default,) {final _that = this;
switch (_that) {
case _KeyTransferQrData():
return $default(_that.qrContent,_that.pin,_that.expiresAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String qrContent,  String pin,  DateTime expiresAt)?  $default,) {final _that = this;
switch (_that) {
case _KeyTransferQrData() when $default != null:
return $default(_that.qrContent,_that.pin,_that.expiresAt);case _:
  return null;

}
}

}

/// @nodoc


class _KeyTransferQrData implements KeyTransferQrData {
  const _KeyTransferQrData({required this.qrContent, required this.pin, required this.expiresAt});
  

@override final  String qrContent;
// 6 digits. Never leaves the device.
@override final  String pin;
@override final  DateTime expiresAt;

/// Create a copy of KeyTransferQrData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KeyTransferQrDataCopyWith<_KeyTransferQrData> get copyWith => __$KeyTransferQrDataCopyWithImpl<_KeyTransferQrData>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _KeyTransferQrData&&(identical(other.qrContent, qrContent) || other.qrContent == qrContent)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,qrContent,pin,expiresAt);

@override
String toString() {
  return 'KeyTransferQrData(qrContent: $qrContent, pin: $pin, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$KeyTransferQrDataCopyWith<$Res> implements $KeyTransferQrDataCopyWith<$Res> {
  factory _$KeyTransferQrDataCopyWith(_KeyTransferQrData value, $Res Function(_KeyTransferQrData) _then) = __$KeyTransferQrDataCopyWithImpl;
@override @useResult
$Res call({
 String qrContent, String pin, DateTime expiresAt
});




}
/// @nodoc
class __$KeyTransferQrDataCopyWithImpl<$Res>
    implements _$KeyTransferQrDataCopyWith<$Res> {
  __$KeyTransferQrDataCopyWithImpl(this._self, this._then);

  final _KeyTransferQrData _self;
  final $Res Function(_KeyTransferQrData) _then;

/// Create a copy of KeyTransferQrData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? qrContent = null,Object? pin = null,Object? expiresAt = null,}) {
  return _then(_KeyTransferQrData(
qrContent: null == qrContent ? _self.qrContent : qrContent // ignore: cast_nullable_to_non_nullable
as String,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
