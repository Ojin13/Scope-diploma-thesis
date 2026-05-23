// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'real_life_stats.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RealLifeStats {

 int get strength; int get intelligence; int get social; int get vitality; int get clarity; int get charisma; int get willpower;
/// Create a copy of RealLifeStats
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RealLifeStatsCopyWith<RealLifeStats> get copyWith => _$RealLifeStatsCopyWithImpl<RealLifeStats>(this as RealLifeStats, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RealLifeStats&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.social, social) || other.social == social)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.clarity, clarity) || other.clarity == clarity)&&(identical(other.charisma, charisma) || other.charisma == charisma)&&(identical(other.willpower, willpower) || other.willpower == willpower));
}


@override
int get hashCode => Object.hash(runtimeType,strength,intelligence,social,vitality,clarity,charisma,willpower);

@override
String toString() {
  return 'RealLifeStats(strength: $strength, intelligence: $intelligence, social: $social, vitality: $vitality, clarity: $clarity, charisma: $charisma, willpower: $willpower)';
}


}

/// @nodoc
abstract mixin class $RealLifeStatsCopyWith<$Res>  {
  factory $RealLifeStatsCopyWith(RealLifeStats value, $Res Function(RealLifeStats) _then) = _$RealLifeStatsCopyWithImpl;
@useResult
$Res call({
 int strength, int intelligence, int social, int vitality, int clarity, int charisma, int willpower
});




}
/// @nodoc
class _$RealLifeStatsCopyWithImpl<$Res>
    implements $RealLifeStatsCopyWith<$Res> {
  _$RealLifeStatsCopyWithImpl(this._self, this._then);

  final RealLifeStats _self;
  final $Res Function(RealLifeStats) _then;

/// Create a copy of RealLifeStats
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? strength = null,Object? intelligence = null,Object? social = null,Object? vitality = null,Object? clarity = null,Object? charisma = null,Object? willpower = null,}) {
  return _then(_self.copyWith(
strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,social: null == social ? _self.social : social // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,clarity: null == clarity ? _self.clarity : clarity // ignore: cast_nullable_to_non_nullable
as int,charisma: null == charisma ? _self.charisma : charisma // ignore: cast_nullable_to_non_nullable
as int,willpower: null == willpower ? _self.willpower : willpower // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RealLifeStats].
extension RealLifeStatsPatterns on RealLifeStats {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RealLifeStats value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RealLifeStats() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RealLifeStats value)  $default,){
final _that = this;
switch (_that) {
case _RealLifeStats():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RealLifeStats value)?  $default,){
final _that = this;
switch (_that) {
case _RealLifeStats() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int strength,  int intelligence,  int social,  int vitality,  int clarity,  int charisma,  int willpower)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RealLifeStats() when $default != null:
return $default(_that.strength,_that.intelligence,_that.social,_that.vitality,_that.clarity,_that.charisma,_that.willpower);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int strength,  int intelligence,  int social,  int vitality,  int clarity,  int charisma,  int willpower)  $default,) {final _that = this;
switch (_that) {
case _RealLifeStats():
return $default(_that.strength,_that.intelligence,_that.social,_that.vitality,_that.clarity,_that.charisma,_that.willpower);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int strength,  int intelligence,  int social,  int vitality,  int clarity,  int charisma,  int willpower)?  $default,) {final _that = this;
switch (_that) {
case _RealLifeStats() when $default != null:
return $default(_that.strength,_that.intelligence,_that.social,_that.vitality,_that.clarity,_that.charisma,_that.willpower);case _:
  return null;

}
}

}

/// @nodoc


class _RealLifeStats extends RealLifeStats {
   _RealLifeStats({required this.strength, required this.intelligence, required this.social, required this.vitality, required this.clarity, required this.charisma, required this.willpower}): super._();
  

@override final  int strength;
@override final  int intelligence;
@override final  int social;
@override final  int vitality;
@override final  int clarity;
@override final  int charisma;
@override final  int willpower;

/// Create a copy of RealLifeStats
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RealLifeStatsCopyWith<_RealLifeStats> get copyWith => __$RealLifeStatsCopyWithImpl<_RealLifeStats>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RealLifeStats&&(identical(other.strength, strength) || other.strength == strength)&&(identical(other.intelligence, intelligence) || other.intelligence == intelligence)&&(identical(other.social, social) || other.social == social)&&(identical(other.vitality, vitality) || other.vitality == vitality)&&(identical(other.clarity, clarity) || other.clarity == clarity)&&(identical(other.charisma, charisma) || other.charisma == charisma)&&(identical(other.willpower, willpower) || other.willpower == willpower));
}


@override
int get hashCode => Object.hash(runtimeType,strength,intelligence,social,vitality,clarity,charisma,willpower);

@override
String toString() {
  return 'RealLifeStats(strength: $strength, intelligence: $intelligence, social: $social, vitality: $vitality, clarity: $clarity, charisma: $charisma, willpower: $willpower)';
}


}

/// @nodoc
abstract mixin class _$RealLifeStatsCopyWith<$Res> implements $RealLifeStatsCopyWith<$Res> {
  factory _$RealLifeStatsCopyWith(_RealLifeStats value, $Res Function(_RealLifeStats) _then) = __$RealLifeStatsCopyWithImpl;
@override @useResult
$Res call({
 int strength, int intelligence, int social, int vitality, int clarity, int charisma, int willpower
});




}
/// @nodoc
class __$RealLifeStatsCopyWithImpl<$Res>
    implements _$RealLifeStatsCopyWith<$Res> {
  __$RealLifeStatsCopyWithImpl(this._self, this._then);

  final _RealLifeStats _self;
  final $Res Function(_RealLifeStats) _then;

/// Create a copy of RealLifeStats
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? strength = null,Object? intelligence = null,Object? social = null,Object? vitality = null,Object? clarity = null,Object? charisma = null,Object? willpower = null,}) {
  return _then(_RealLifeStats(
strength: null == strength ? _self.strength : strength // ignore: cast_nullable_to_non_nullable
as int,intelligence: null == intelligence ? _self.intelligence : intelligence // ignore: cast_nullable_to_non_nullable
as int,social: null == social ? _self.social : social // ignore: cast_nullable_to_non_nullable
as int,vitality: null == vitality ? _self.vitality : vitality // ignore: cast_nullable_to_non_nullable
as int,clarity: null == clarity ? _self.clarity : clarity // ignore: cast_nullable_to_non_nullable
as int,charisma: null == charisma ? _self.charisma : charisma // ignore: cast_nullable_to_non_nullable
as int,willpower: null == willpower ? _self.willpower : willpower // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
