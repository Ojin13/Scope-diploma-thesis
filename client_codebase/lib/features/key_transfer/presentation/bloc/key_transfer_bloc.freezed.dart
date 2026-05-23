// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'key_transfer_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KeyTransferEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyTransferEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferEvent()';
}


}

/// @nodoc
class $KeyTransferEventCopyWith<$Res>  {
$KeyTransferEventCopyWith(KeyTransferEvent _, $Res Function(KeyTransferEvent) __);
}


/// Adds pattern-matching-related methods to [KeyTransferEvent].
extension KeyTransferEventPatterns on KeyTransferEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GenerateQr value)?  generateQr,TResult Function( _CancelTransfer value)?  cancelTransfer,TResult Function( _QrExpiredEvent value)?  qrExpired,TResult Function( _StartScanning value)?  startScanning,TResult Function( _QrScanned value)?  qrScanned,TResult Function( _SubmitPin value)?  submitPin,TResult Function( _Retry value)?  retry,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GenerateQr() when generateQr != null:
return generateQr(_that);case _CancelTransfer() when cancelTransfer != null:
return cancelTransfer(_that);case _QrExpiredEvent() when qrExpired != null:
return qrExpired(_that);case _StartScanning() when startScanning != null:
return startScanning(_that);case _QrScanned() when qrScanned != null:
return qrScanned(_that);case _SubmitPin() when submitPin != null:
return submitPin(_that);case _Retry() when retry != null:
return retry(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GenerateQr value)  generateQr,required TResult Function( _CancelTransfer value)  cancelTransfer,required TResult Function( _QrExpiredEvent value)  qrExpired,required TResult Function( _StartScanning value)  startScanning,required TResult Function( _QrScanned value)  qrScanned,required TResult Function( _SubmitPin value)  submitPin,required TResult Function( _Retry value)  retry,}){
final _that = this;
switch (_that) {
case _GenerateQr():
return generateQr(_that);case _CancelTransfer():
return cancelTransfer(_that);case _QrExpiredEvent():
return qrExpired(_that);case _StartScanning():
return startScanning(_that);case _QrScanned():
return qrScanned(_that);case _SubmitPin():
return submitPin(_that);case _Retry():
return retry(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GenerateQr value)?  generateQr,TResult? Function( _CancelTransfer value)?  cancelTransfer,TResult? Function( _QrExpiredEvent value)?  qrExpired,TResult? Function( _StartScanning value)?  startScanning,TResult? Function( _QrScanned value)?  qrScanned,TResult? Function( _SubmitPin value)?  submitPin,TResult? Function( _Retry value)?  retry,}){
final _that = this;
switch (_that) {
case _GenerateQr() when generateQr != null:
return generateQr(_that);case _CancelTransfer() when cancelTransfer != null:
return cancelTransfer(_that);case _QrExpiredEvent() when qrExpired != null:
return qrExpired(_that);case _StartScanning() when startScanning != null:
return startScanning(_that);case _QrScanned() when qrScanned != null:
return qrScanned(_that);case _SubmitPin() when submitPin != null:
return submitPin(_that);case _Retry() when retry != null:
return retry(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  generateQr,TResult Function()?  cancelTransfer,TResult Function()?  qrExpired,TResult Function()?  startScanning,TResult Function( String qrContent)?  qrScanned,TResult Function( String pin)?  submitPin,TResult Function()?  retry,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GenerateQr() when generateQr != null:
return generateQr();case _CancelTransfer() when cancelTransfer != null:
return cancelTransfer();case _QrExpiredEvent() when qrExpired != null:
return qrExpired();case _StartScanning() when startScanning != null:
return startScanning();case _QrScanned() when qrScanned != null:
return qrScanned(_that.qrContent);case _SubmitPin() when submitPin != null:
return submitPin(_that.pin);case _Retry() when retry != null:
return retry();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  generateQr,required TResult Function()  cancelTransfer,required TResult Function()  qrExpired,required TResult Function()  startScanning,required TResult Function( String qrContent)  qrScanned,required TResult Function( String pin)  submitPin,required TResult Function()  retry,}) {final _that = this;
switch (_that) {
case _GenerateQr():
return generateQr();case _CancelTransfer():
return cancelTransfer();case _QrExpiredEvent():
return qrExpired();case _StartScanning():
return startScanning();case _QrScanned():
return qrScanned(_that.qrContent);case _SubmitPin():
return submitPin(_that.pin);case _Retry():
return retry();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  generateQr,TResult? Function()?  cancelTransfer,TResult? Function()?  qrExpired,TResult? Function()?  startScanning,TResult? Function( String qrContent)?  qrScanned,TResult? Function( String pin)?  submitPin,TResult? Function()?  retry,}) {final _that = this;
switch (_that) {
case _GenerateQr() when generateQr != null:
return generateQr();case _CancelTransfer() when cancelTransfer != null:
return cancelTransfer();case _QrExpiredEvent() when qrExpired != null:
return qrExpired();case _StartScanning() when startScanning != null:
return startScanning();case _QrScanned() when qrScanned != null:
return qrScanned(_that.qrContent);case _SubmitPin() when submitPin != null:
return submitPin(_that.pin);case _Retry() when retry != null:
return retry();case _:
  return null;

}
}

}

/// @nodoc


class _GenerateQr implements KeyTransferEvent {
  const _GenerateQr();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GenerateQr);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferEvent.generateQr()';
}


}




/// @nodoc


class _CancelTransfer implements KeyTransferEvent {
  const _CancelTransfer();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CancelTransfer);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferEvent.cancelTransfer()';
}


}




/// @nodoc


class _QrExpiredEvent implements KeyTransferEvent {
  const _QrExpiredEvent();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QrExpiredEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferEvent.qrExpired()';
}


}




/// @nodoc


class _StartScanning implements KeyTransferEvent {
  const _StartScanning();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartScanning);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferEvent.startScanning()';
}


}




/// @nodoc


class _QrScanned implements KeyTransferEvent {
  const _QrScanned(this.qrContent);
  

 final  String qrContent;

/// Create a copy of KeyTransferEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QrScannedCopyWith<_QrScanned> get copyWith => __$QrScannedCopyWithImpl<_QrScanned>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QrScanned&&(identical(other.qrContent, qrContent) || other.qrContent == qrContent));
}


@override
int get hashCode => Object.hash(runtimeType,qrContent);

@override
String toString() {
  return 'KeyTransferEvent.qrScanned(qrContent: $qrContent)';
}


}

/// @nodoc
abstract mixin class _$QrScannedCopyWith<$Res> implements $KeyTransferEventCopyWith<$Res> {
  factory _$QrScannedCopyWith(_QrScanned value, $Res Function(_QrScanned) _then) = __$QrScannedCopyWithImpl;
@useResult
$Res call({
 String qrContent
});




}
/// @nodoc
class __$QrScannedCopyWithImpl<$Res>
    implements _$QrScannedCopyWith<$Res> {
  __$QrScannedCopyWithImpl(this._self, this._then);

  final _QrScanned _self;
  final $Res Function(_QrScanned) _then;

/// Create a copy of KeyTransferEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? qrContent = null,}) {
  return _then(_QrScanned(
null == qrContent ? _self.qrContent : qrContent // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SubmitPin implements KeyTransferEvent {
  const _SubmitPin(this.pin);
  

 final  String pin;

/// Create a copy of KeyTransferEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitPinCopyWith<_SubmitPin> get copyWith => __$SubmitPinCopyWithImpl<_SubmitPin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SubmitPin&&(identical(other.pin, pin) || other.pin == pin));
}


@override
int get hashCode => Object.hash(runtimeType,pin);

@override
String toString() {
  return 'KeyTransferEvent.submitPin(pin: $pin)';
}


}

/// @nodoc
abstract mixin class _$SubmitPinCopyWith<$Res> implements $KeyTransferEventCopyWith<$Res> {
  factory _$SubmitPinCopyWith(_SubmitPin value, $Res Function(_SubmitPin) _then) = __$SubmitPinCopyWithImpl;
@useResult
$Res call({
 String pin
});




}
/// @nodoc
class __$SubmitPinCopyWithImpl<$Res>
    implements _$SubmitPinCopyWith<$Res> {
  __$SubmitPinCopyWithImpl(this._self, this._then);

  final _SubmitPin _self;
  final $Res Function(_SubmitPin) _then;

/// Create a copy of KeyTransferEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? pin = null,}) {
  return _then(_SubmitPin(
null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Retry implements KeyTransferEvent {
  const _Retry();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Retry);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferEvent.retry()';
}


}




/// @nodoc
mixin _$KeyTransferState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KeyTransferState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferState()';
}


}

/// @nodoc
class $KeyTransferStateCopyWith<$Res>  {
$KeyTransferStateCopyWith(KeyTransferState _, $Res Function(KeyTransferState) __);
}


/// Adds pattern-matching-related methods to [KeyTransferState].
extension KeyTransferStatePatterns on KeyTransferState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( _GeneratingQr value)?  generatingQr,TResult Function( _DisplayingQr value)?  displayingQr,TResult Function( _QrExpired value)?  qrExpired,TResult Function( _Scanning value)?  scanning,TResult Function( _ValidatingToken value)?  validatingToken,TResult Function( _EnteringPin value)?  enteringPin,TResult Function( _Completing value)?  completing,TResult Function( _TransferSuccess value)?  success,TResult Function( _Error value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _GeneratingQr() when generatingQr != null:
return generatingQr(_that);case _DisplayingQr() when displayingQr != null:
return displayingQr(_that);case _QrExpired() when qrExpired != null:
return qrExpired(_that);case _Scanning() when scanning != null:
return scanning(_that);case _ValidatingToken() when validatingToken != null:
return validatingToken(_that);case _EnteringPin() when enteringPin != null:
return enteringPin(_that);case _Completing() when completing != null:
return completing(_that);case _TransferSuccess() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( _GeneratingQr value)  generatingQr,required TResult Function( _DisplayingQr value)  displayingQr,required TResult Function( _QrExpired value)  qrExpired,required TResult Function( _Scanning value)  scanning,required TResult Function( _ValidatingToken value)  validatingToken,required TResult Function( _EnteringPin value)  enteringPin,required TResult Function( _Completing value)  completing,required TResult Function( _TransferSuccess value)  success,required TResult Function( _Error value)  error,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case _GeneratingQr():
return generatingQr(_that);case _DisplayingQr():
return displayingQr(_that);case _QrExpired():
return qrExpired(_that);case _Scanning():
return scanning(_that);case _ValidatingToken():
return validatingToken(_that);case _EnteringPin():
return enteringPin(_that);case _Completing():
return completing(_that);case _TransferSuccess():
return success(_that);case _Error():
return error(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( _GeneratingQr value)?  generatingQr,TResult? Function( _DisplayingQr value)?  displayingQr,TResult? Function( _QrExpired value)?  qrExpired,TResult? Function( _Scanning value)?  scanning,TResult? Function( _ValidatingToken value)?  validatingToken,TResult? Function( _EnteringPin value)?  enteringPin,TResult? Function( _Completing value)?  completing,TResult? Function( _TransferSuccess value)?  success,TResult? Function( _Error value)?  error,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case _GeneratingQr() when generatingQr != null:
return generatingQr(_that);case _DisplayingQr() when displayingQr != null:
return displayingQr(_that);case _QrExpired() when qrExpired != null:
return qrExpired(_that);case _Scanning() when scanning != null:
return scanning(_that);case _ValidatingToken() when validatingToken != null:
return validatingToken(_that);case _EnteringPin() when enteringPin != null:
return enteringPin(_that);case _Completing() when completing != null:
return completing(_that);case _TransferSuccess() when success != null:
return success(_that);case _Error() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  generatingQr,TResult Function( String qrContent,  String pin,  DateTime expiresAt)?  displayingQr,TResult Function()?  qrExpired,TResult Function()?  scanning,TResult Function()?  validatingToken,TResult Function( KeyTransferPayload payload)?  enteringPin,TResult Function()?  completing,TResult Function()?  success,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _GeneratingQr() when generatingQr != null:
return generatingQr();case _DisplayingQr() when displayingQr != null:
return displayingQr(_that.qrContent,_that.pin,_that.expiresAt);case _QrExpired() when qrExpired != null:
return qrExpired();case _Scanning() when scanning != null:
return scanning();case _ValidatingToken() when validatingToken != null:
return validatingToken();case _EnteringPin() when enteringPin != null:
return enteringPin(_that.payload);case _Completing() when completing != null:
return completing();case _TransferSuccess() when success != null:
return success();case _Error() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  generatingQr,required TResult Function( String qrContent,  String pin,  DateTime expiresAt)  displayingQr,required TResult Function()  qrExpired,required TResult Function()  scanning,required TResult Function()  validatingToken,required TResult Function( KeyTransferPayload payload)  enteringPin,required TResult Function()  completing,required TResult Function()  success,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case _GeneratingQr():
return generatingQr();case _DisplayingQr():
return displayingQr(_that.qrContent,_that.pin,_that.expiresAt);case _QrExpired():
return qrExpired();case _Scanning():
return scanning();case _ValidatingToken():
return validatingToken();case _EnteringPin():
return enteringPin(_that.payload);case _Completing():
return completing();case _TransferSuccess():
return success();case _Error():
return error(_that.message);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  generatingQr,TResult? Function( String qrContent,  String pin,  DateTime expiresAt)?  displayingQr,TResult? Function()?  qrExpired,TResult? Function()?  scanning,TResult? Function()?  validatingToken,TResult? Function( KeyTransferPayload payload)?  enteringPin,TResult? Function()?  completing,TResult? Function()?  success,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case _GeneratingQr() when generatingQr != null:
return generatingQr();case _DisplayingQr() when displayingQr != null:
return displayingQr(_that.qrContent,_that.pin,_that.expiresAt);case _QrExpired() when qrExpired != null:
return qrExpired();case _Scanning() when scanning != null:
return scanning();case _ValidatingToken() when validatingToken != null:
return validatingToken();case _EnteringPin() when enteringPin != null:
return enteringPin(_that.payload);case _Completing() when completing != null:
return completing();case _TransferSuccess() when success != null:
return success();case _Error() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements KeyTransferState {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferState.initial()';
}


}




/// @nodoc


class _GeneratingQr implements KeyTransferState {
  const _GeneratingQr();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeneratingQr);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferState.generatingQr()';
}


}




/// @nodoc


class _DisplayingQr implements KeyTransferState {
  const _DisplayingQr({required this.qrContent, required this.pin, required this.expiresAt});
  

 final  String qrContent;
 final  String pin;
 final  DateTime expiresAt;

/// Create a copy of KeyTransferState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplayingQrCopyWith<_DisplayingQr> get copyWith => __$DisplayingQrCopyWithImpl<_DisplayingQr>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplayingQr&&(identical(other.qrContent, qrContent) || other.qrContent == qrContent)&&(identical(other.pin, pin) || other.pin == pin)&&(identical(other.expiresAt, expiresAt) || other.expiresAt == expiresAt));
}


@override
int get hashCode => Object.hash(runtimeType,qrContent,pin,expiresAt);

@override
String toString() {
  return 'KeyTransferState.displayingQr(qrContent: $qrContent, pin: $pin, expiresAt: $expiresAt)';
}


}

/// @nodoc
abstract mixin class _$DisplayingQrCopyWith<$Res> implements $KeyTransferStateCopyWith<$Res> {
  factory _$DisplayingQrCopyWith(_DisplayingQr value, $Res Function(_DisplayingQr) _then) = __$DisplayingQrCopyWithImpl;
@useResult
$Res call({
 String qrContent, String pin, DateTime expiresAt
});




}
/// @nodoc
class __$DisplayingQrCopyWithImpl<$Res>
    implements _$DisplayingQrCopyWith<$Res> {
  __$DisplayingQrCopyWithImpl(this._self, this._then);

  final _DisplayingQr _self;
  final $Res Function(_DisplayingQr) _then;

/// Create a copy of KeyTransferState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? qrContent = null,Object? pin = null,Object? expiresAt = null,}) {
  return _then(_DisplayingQr(
qrContent: null == qrContent ? _self.qrContent : qrContent // ignore: cast_nullable_to_non_nullable
as String,pin: null == pin ? _self.pin : pin // ignore: cast_nullable_to_non_nullable
as String,expiresAt: null == expiresAt ? _self.expiresAt : expiresAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

/// @nodoc


class _QrExpired implements KeyTransferState {
  const _QrExpired();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QrExpired);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferState.qrExpired()';
}


}




/// @nodoc


class _Scanning implements KeyTransferState {
  const _Scanning();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Scanning);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferState.scanning()';
}


}




/// @nodoc


class _ValidatingToken implements KeyTransferState {
  const _ValidatingToken();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ValidatingToken);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferState.validatingToken()';
}


}




/// @nodoc


class _EnteringPin implements KeyTransferState {
  const _EnteringPin({required this.payload});
  

 final  KeyTransferPayload payload;

/// Create a copy of KeyTransferState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EnteringPinCopyWith<_EnteringPin> get copyWith => __$EnteringPinCopyWithImpl<_EnteringPin>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _EnteringPin&&(identical(other.payload, payload) || other.payload == payload));
}


@override
int get hashCode => Object.hash(runtimeType,payload);

@override
String toString() {
  return 'KeyTransferState.enteringPin(payload: $payload)';
}


}

/// @nodoc
abstract mixin class _$EnteringPinCopyWith<$Res> implements $KeyTransferStateCopyWith<$Res> {
  factory _$EnteringPinCopyWith(_EnteringPin value, $Res Function(_EnteringPin) _then) = __$EnteringPinCopyWithImpl;
@useResult
$Res call({
 KeyTransferPayload payload
});


$KeyTransferPayloadCopyWith<$Res> get payload;

}
/// @nodoc
class __$EnteringPinCopyWithImpl<$Res>
    implements _$EnteringPinCopyWith<$Res> {
  __$EnteringPinCopyWithImpl(this._self, this._then);

  final _EnteringPin _self;
  final $Res Function(_EnteringPin) _then;

/// Create a copy of KeyTransferState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? payload = null,}) {
  return _then(_EnteringPin(
payload: null == payload ? _self.payload : payload // ignore: cast_nullable_to_non_nullable
as KeyTransferPayload,
  ));
}

/// Create a copy of KeyTransferState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KeyTransferPayloadCopyWith<$Res> get payload {
  
  return $KeyTransferPayloadCopyWith<$Res>(_self.payload, (value) {
    return _then(_self.copyWith(payload: value));
  });
}
}

/// @nodoc


class _Completing implements KeyTransferState {
  const _Completing();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Completing);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferState.completing()';
}


}




/// @nodoc


class _TransferSuccess implements KeyTransferState {
  const _TransferSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TransferSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'KeyTransferState.success()';
}


}




/// @nodoc


class _Error implements KeyTransferState {
  const _Error({required this.message});
  

 final  String message;

/// Create a copy of KeyTransferState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ErrorCopyWith<_Error> get copyWith => __$ErrorCopyWithImpl<_Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'KeyTransferState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ErrorCopyWith<$Res> implements $KeyTransferStateCopyWith<$Res> {
  factory _$ErrorCopyWith(_Error value, $Res Function(_Error) _then) = __$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ErrorCopyWithImpl<$Res>
    implements _$ErrorCopyWith<$Res> {
  __$ErrorCopyWithImpl(this._self, this._then);

  final _Error _self;
  final $Res Function(_Error) _then;

/// Create a copy of KeyTransferState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Error(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
