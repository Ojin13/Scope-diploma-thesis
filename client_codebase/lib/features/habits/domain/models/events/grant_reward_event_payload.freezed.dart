// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grant_reward_event_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GrantRewardEventPayload {

 int get goldAmount; int get expAmount; RewardReason get reason; DateTime get occurredAt; int get silverAmount; String? get idempotencyKey;
/// Create a copy of GrantRewardEventPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GrantRewardEventPayloadCopyWith<GrantRewardEventPayload> get copyWith => _$GrantRewardEventPayloadCopyWithImpl<GrantRewardEventPayload>(this as GrantRewardEventPayload, _$identity);

  /// Serializes this GrantRewardEventPayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GrantRewardEventPayload&&(identical(other.goldAmount, goldAmount) || other.goldAmount == goldAmount)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.silverAmount, silverAmount) || other.silverAmount == silverAmount)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goldAmount,expAmount,reason,occurredAt,silverAmount,idempotencyKey);

@override
String toString() {
  return 'GrantRewardEventPayload(goldAmount: $goldAmount, expAmount: $expAmount, reason: $reason, occurredAt: $occurredAt, silverAmount: $silverAmount, idempotencyKey: $idempotencyKey)';
}


}

/// @nodoc
abstract mixin class $GrantRewardEventPayloadCopyWith<$Res>  {
  factory $GrantRewardEventPayloadCopyWith(GrantRewardEventPayload value, $Res Function(GrantRewardEventPayload) _then) = _$GrantRewardEventPayloadCopyWithImpl;
@useResult
$Res call({
 int goldAmount, int expAmount, RewardReason reason, DateTime occurredAt, int silverAmount, String? idempotencyKey
});




}
/// @nodoc
class _$GrantRewardEventPayloadCopyWithImpl<$Res>
    implements $GrantRewardEventPayloadCopyWith<$Res> {
  _$GrantRewardEventPayloadCopyWithImpl(this._self, this._then);

  final GrantRewardEventPayload _self;
  final $Res Function(GrantRewardEventPayload) _then;

/// Create a copy of GrantRewardEventPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goldAmount = null,Object? expAmount = null,Object? reason = null,Object? occurredAt = null,Object? silverAmount = null,Object? idempotencyKey = freezed,}) {
  return _then(_self.copyWith(
goldAmount: null == goldAmount ? _self.goldAmount : goldAmount // ignore: cast_nullable_to_non_nullable
as int,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as RewardReason,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,silverAmount: null == silverAmount ? _self.silverAmount : silverAmount // ignore: cast_nullable_to_non_nullable
as int,idempotencyKey: freezed == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GrantRewardEventPayload].
extension GrantRewardEventPayloadPatterns on GrantRewardEventPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GrantRewardEventPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GrantRewardEventPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GrantRewardEventPayload value)  $default,){
final _that = this;
switch (_that) {
case _GrantRewardEventPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GrantRewardEventPayload value)?  $default,){
final _that = this;
switch (_that) {
case _GrantRewardEventPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int goldAmount,  int expAmount,  RewardReason reason,  DateTime occurredAt,  int silverAmount,  String? idempotencyKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GrantRewardEventPayload() when $default != null:
return $default(_that.goldAmount,_that.expAmount,_that.reason,_that.occurredAt,_that.silverAmount,_that.idempotencyKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int goldAmount,  int expAmount,  RewardReason reason,  DateTime occurredAt,  int silverAmount,  String? idempotencyKey)  $default,) {final _that = this;
switch (_that) {
case _GrantRewardEventPayload():
return $default(_that.goldAmount,_that.expAmount,_that.reason,_that.occurredAt,_that.silverAmount,_that.idempotencyKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int goldAmount,  int expAmount,  RewardReason reason,  DateTime occurredAt,  int silverAmount,  String? idempotencyKey)?  $default,) {final _that = this;
switch (_that) {
case _GrantRewardEventPayload() when $default != null:
return $default(_that.goldAmount,_that.expAmount,_that.reason,_that.occurredAt,_that.silverAmount,_that.idempotencyKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GrantRewardEventPayload implements GrantRewardEventPayload {
   _GrantRewardEventPayload({required this.goldAmount, required this.expAmount, required this.reason, required this.occurredAt, this.silverAmount = 0, this.idempotencyKey});
  factory _GrantRewardEventPayload.fromJson(Map<String, dynamic> json) => _$GrantRewardEventPayloadFromJson(json);

@override final  int goldAmount;
@override final  int expAmount;
@override final  RewardReason reason;
@override final  DateTime occurredAt;
@override@JsonKey() final  int silverAmount;
@override final  String? idempotencyKey;

/// Create a copy of GrantRewardEventPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GrantRewardEventPayloadCopyWith<_GrantRewardEventPayload> get copyWith => __$GrantRewardEventPayloadCopyWithImpl<_GrantRewardEventPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GrantRewardEventPayloadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GrantRewardEventPayload&&(identical(other.goldAmount, goldAmount) || other.goldAmount == goldAmount)&&(identical(other.expAmount, expAmount) || other.expAmount == expAmount)&&(identical(other.reason, reason) || other.reason == reason)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt)&&(identical(other.silverAmount, silverAmount) || other.silverAmount == silverAmount)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,goldAmount,expAmount,reason,occurredAt,silverAmount,idempotencyKey);

@override
String toString() {
  return 'GrantRewardEventPayload(goldAmount: $goldAmount, expAmount: $expAmount, reason: $reason, occurredAt: $occurredAt, silverAmount: $silverAmount, idempotencyKey: $idempotencyKey)';
}


}

/// @nodoc
abstract mixin class _$GrantRewardEventPayloadCopyWith<$Res> implements $GrantRewardEventPayloadCopyWith<$Res> {
  factory _$GrantRewardEventPayloadCopyWith(_GrantRewardEventPayload value, $Res Function(_GrantRewardEventPayload) _then) = __$GrantRewardEventPayloadCopyWithImpl;
@override @useResult
$Res call({
 int goldAmount, int expAmount, RewardReason reason, DateTime occurredAt, int silverAmount, String? idempotencyKey
});




}
/// @nodoc
class __$GrantRewardEventPayloadCopyWithImpl<$Res>
    implements _$GrantRewardEventPayloadCopyWith<$Res> {
  __$GrantRewardEventPayloadCopyWithImpl(this._self, this._then);

  final _GrantRewardEventPayload _self;
  final $Res Function(_GrantRewardEventPayload) _then;

/// Create a copy of GrantRewardEventPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goldAmount = null,Object? expAmount = null,Object? reason = null,Object? occurredAt = null,Object? silverAmount = null,Object? idempotencyKey = freezed,}) {
  return _then(_GrantRewardEventPayload(
goldAmount: null == goldAmount ? _self.goldAmount : goldAmount // ignore: cast_nullable_to_non_nullable
as int,expAmount: null == expAmount ? _self.expAmount : expAmount // ignore: cast_nullable_to_non_nullable
as int,reason: null == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as RewardReason,occurredAt: null == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime,silverAmount: null == silverAmount ? _self.silverAmount : silverAmount // ignore: cast_nullable_to_non_nullable
as int,idempotencyKey: freezed == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
