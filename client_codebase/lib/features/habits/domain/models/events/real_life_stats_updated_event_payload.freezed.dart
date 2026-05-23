// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'real_life_stats_updated_event_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RealLifeStatsUpdatedEventPayload {

 int get realLifeStrength; int get realLifeIntelligence; int get realLifeSocial; int get realLifeVitality; int get realLifeClarity; int get realLifeCharisma; int get realLifeWillpower;
/// Create a copy of RealLifeStatsUpdatedEventPayload
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RealLifeStatsUpdatedEventPayloadCopyWith<RealLifeStatsUpdatedEventPayload> get copyWith => _$RealLifeStatsUpdatedEventPayloadCopyWithImpl<RealLifeStatsUpdatedEventPayload>(this as RealLifeStatsUpdatedEventPayload, _$identity);

  /// Serializes this RealLifeStatsUpdatedEventPayload to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RealLifeStatsUpdatedEventPayload&&(identical(other.realLifeStrength, realLifeStrength) || other.realLifeStrength == realLifeStrength)&&(identical(other.realLifeIntelligence, realLifeIntelligence) || other.realLifeIntelligence == realLifeIntelligence)&&(identical(other.realLifeSocial, realLifeSocial) || other.realLifeSocial == realLifeSocial)&&(identical(other.realLifeVitality, realLifeVitality) || other.realLifeVitality == realLifeVitality)&&(identical(other.realLifeClarity, realLifeClarity) || other.realLifeClarity == realLifeClarity)&&(identical(other.realLifeCharisma, realLifeCharisma) || other.realLifeCharisma == realLifeCharisma)&&(identical(other.realLifeWillpower, realLifeWillpower) || other.realLifeWillpower == realLifeWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,realLifeStrength,realLifeIntelligence,realLifeSocial,realLifeVitality,realLifeClarity,realLifeCharisma,realLifeWillpower);

@override
String toString() {
  return 'RealLifeStatsUpdatedEventPayload(realLifeStrength: $realLifeStrength, realLifeIntelligence: $realLifeIntelligence, realLifeSocial: $realLifeSocial, realLifeVitality: $realLifeVitality, realLifeClarity: $realLifeClarity, realLifeCharisma: $realLifeCharisma, realLifeWillpower: $realLifeWillpower)';
}


}

/// @nodoc
abstract mixin class $RealLifeStatsUpdatedEventPayloadCopyWith<$Res>  {
  factory $RealLifeStatsUpdatedEventPayloadCopyWith(RealLifeStatsUpdatedEventPayload value, $Res Function(RealLifeStatsUpdatedEventPayload) _then) = _$RealLifeStatsUpdatedEventPayloadCopyWithImpl;
@useResult
$Res call({
 int realLifeStrength, int realLifeIntelligence, int realLifeSocial, int realLifeVitality, int realLifeClarity, int realLifeCharisma, int realLifeWillpower
});




}
/// @nodoc
class _$RealLifeStatsUpdatedEventPayloadCopyWithImpl<$Res>
    implements $RealLifeStatsUpdatedEventPayloadCopyWith<$Res> {
  _$RealLifeStatsUpdatedEventPayloadCopyWithImpl(this._self, this._then);

  final RealLifeStatsUpdatedEventPayload _self;
  final $Res Function(RealLifeStatsUpdatedEventPayload) _then;

/// Create a copy of RealLifeStatsUpdatedEventPayload
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? realLifeStrength = null,Object? realLifeIntelligence = null,Object? realLifeSocial = null,Object? realLifeVitality = null,Object? realLifeClarity = null,Object? realLifeCharisma = null,Object? realLifeWillpower = null,}) {
  return _then(_self.copyWith(
realLifeStrength: null == realLifeStrength ? _self.realLifeStrength : realLifeStrength // ignore: cast_nullable_to_non_nullable
as int,realLifeIntelligence: null == realLifeIntelligence ? _self.realLifeIntelligence : realLifeIntelligence // ignore: cast_nullable_to_non_nullable
as int,realLifeSocial: null == realLifeSocial ? _self.realLifeSocial : realLifeSocial // ignore: cast_nullable_to_non_nullable
as int,realLifeVitality: null == realLifeVitality ? _self.realLifeVitality : realLifeVitality // ignore: cast_nullable_to_non_nullable
as int,realLifeClarity: null == realLifeClarity ? _self.realLifeClarity : realLifeClarity // ignore: cast_nullable_to_non_nullable
as int,realLifeCharisma: null == realLifeCharisma ? _self.realLifeCharisma : realLifeCharisma // ignore: cast_nullable_to_non_nullable
as int,realLifeWillpower: null == realLifeWillpower ? _self.realLifeWillpower : realLifeWillpower // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RealLifeStatsUpdatedEventPayload].
extension RealLifeStatsUpdatedEventPayloadPatterns on RealLifeStatsUpdatedEventPayload {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RealLifeStatsUpdatedEventPayload value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RealLifeStatsUpdatedEventPayload() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RealLifeStatsUpdatedEventPayload value)  $default,){
final _that = this;
switch (_that) {
case _RealLifeStatsUpdatedEventPayload():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RealLifeStatsUpdatedEventPayload value)?  $default,){
final _that = this;
switch (_that) {
case _RealLifeStatsUpdatedEventPayload() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RealLifeStatsUpdatedEventPayload() when $default != null:
return $default(_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower)  $default,) {final _that = this;
switch (_that) {
case _RealLifeStatsUpdatedEventPayload():
return $default(_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int realLifeStrength,  int realLifeIntelligence,  int realLifeSocial,  int realLifeVitality,  int realLifeClarity,  int realLifeCharisma,  int realLifeWillpower)?  $default,) {final _that = this;
switch (_that) {
case _RealLifeStatsUpdatedEventPayload() when $default != null:
return $default(_that.realLifeStrength,_that.realLifeIntelligence,_that.realLifeSocial,_that.realLifeVitality,_that.realLifeClarity,_that.realLifeCharisma,_that.realLifeWillpower);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RealLifeStatsUpdatedEventPayload implements RealLifeStatsUpdatedEventPayload {
   _RealLifeStatsUpdatedEventPayload({required this.realLifeStrength, required this.realLifeIntelligence, required this.realLifeSocial, required this.realLifeVitality, required this.realLifeClarity, required this.realLifeCharisma, required this.realLifeWillpower});
  factory _RealLifeStatsUpdatedEventPayload.fromJson(Map<String, dynamic> json) => _$RealLifeStatsUpdatedEventPayloadFromJson(json);

@override final  int realLifeStrength;
@override final  int realLifeIntelligence;
@override final  int realLifeSocial;
@override final  int realLifeVitality;
@override final  int realLifeClarity;
@override final  int realLifeCharisma;
@override final  int realLifeWillpower;

/// Create a copy of RealLifeStatsUpdatedEventPayload
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RealLifeStatsUpdatedEventPayloadCopyWith<_RealLifeStatsUpdatedEventPayload> get copyWith => __$RealLifeStatsUpdatedEventPayloadCopyWithImpl<_RealLifeStatsUpdatedEventPayload>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RealLifeStatsUpdatedEventPayloadToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RealLifeStatsUpdatedEventPayload&&(identical(other.realLifeStrength, realLifeStrength) || other.realLifeStrength == realLifeStrength)&&(identical(other.realLifeIntelligence, realLifeIntelligence) || other.realLifeIntelligence == realLifeIntelligence)&&(identical(other.realLifeSocial, realLifeSocial) || other.realLifeSocial == realLifeSocial)&&(identical(other.realLifeVitality, realLifeVitality) || other.realLifeVitality == realLifeVitality)&&(identical(other.realLifeClarity, realLifeClarity) || other.realLifeClarity == realLifeClarity)&&(identical(other.realLifeCharisma, realLifeCharisma) || other.realLifeCharisma == realLifeCharisma)&&(identical(other.realLifeWillpower, realLifeWillpower) || other.realLifeWillpower == realLifeWillpower));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,realLifeStrength,realLifeIntelligence,realLifeSocial,realLifeVitality,realLifeClarity,realLifeCharisma,realLifeWillpower);

@override
String toString() {
  return 'RealLifeStatsUpdatedEventPayload(realLifeStrength: $realLifeStrength, realLifeIntelligence: $realLifeIntelligence, realLifeSocial: $realLifeSocial, realLifeVitality: $realLifeVitality, realLifeClarity: $realLifeClarity, realLifeCharisma: $realLifeCharisma, realLifeWillpower: $realLifeWillpower)';
}


}

/// @nodoc
abstract mixin class _$RealLifeStatsUpdatedEventPayloadCopyWith<$Res> implements $RealLifeStatsUpdatedEventPayloadCopyWith<$Res> {
  factory _$RealLifeStatsUpdatedEventPayloadCopyWith(_RealLifeStatsUpdatedEventPayload value, $Res Function(_RealLifeStatsUpdatedEventPayload) _then) = __$RealLifeStatsUpdatedEventPayloadCopyWithImpl;
@override @useResult
$Res call({
 int realLifeStrength, int realLifeIntelligence, int realLifeSocial, int realLifeVitality, int realLifeClarity, int realLifeCharisma, int realLifeWillpower
});




}
/// @nodoc
class __$RealLifeStatsUpdatedEventPayloadCopyWithImpl<$Res>
    implements _$RealLifeStatsUpdatedEventPayloadCopyWith<$Res> {
  __$RealLifeStatsUpdatedEventPayloadCopyWithImpl(this._self, this._then);

  final _RealLifeStatsUpdatedEventPayload _self;
  final $Res Function(_RealLifeStatsUpdatedEventPayload) _then;

/// Create a copy of RealLifeStatsUpdatedEventPayload
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? realLifeStrength = null,Object? realLifeIntelligence = null,Object? realLifeSocial = null,Object? realLifeVitality = null,Object? realLifeClarity = null,Object? realLifeCharisma = null,Object? realLifeWillpower = null,}) {
  return _then(_RealLifeStatsUpdatedEventPayload(
realLifeStrength: null == realLifeStrength ? _self.realLifeStrength : realLifeStrength // ignore: cast_nullable_to_non_nullable
as int,realLifeIntelligence: null == realLifeIntelligence ? _self.realLifeIntelligence : realLifeIntelligence // ignore: cast_nullable_to_non_nullable
as int,realLifeSocial: null == realLifeSocial ? _self.realLifeSocial : realLifeSocial // ignore: cast_nullable_to_non_nullable
as int,realLifeVitality: null == realLifeVitality ? _self.realLifeVitality : realLifeVitality // ignore: cast_nullable_to_non_nullable
as int,realLifeClarity: null == realLifeClarity ? _self.realLifeClarity : realLifeClarity // ignore: cast_nullable_to_non_nullable
as int,realLifeCharisma: null == realLifeCharisma ? _self.realLifeCharisma : realLifeCharisma // ignore: cast_nullable_to_non_nullable
as int,realLifeWillpower: null == realLifeWillpower ? _self.realLifeWillpower : realLifeWillpower // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
