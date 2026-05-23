// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arena_fight.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ArenaFight {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get opponentId; bool get isVictory; int get numberOfTurns; bool get isDeleted;
/// Create a copy of ArenaFight
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArenaFightCopyWith<ArenaFight> get copyWith => _$ArenaFightCopyWithImpl<ArenaFight>(this as ArenaFight, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArenaFight&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.opponentId, opponentId) || other.opponentId == opponentId)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfTurns, numberOfTurns) || other.numberOfTurns == numberOfTurns)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,opponentId,isVictory,numberOfTurns,isDeleted);

@override
String toString() {
  return 'ArenaFight(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, opponentId: $opponentId, isVictory: $isVictory, numberOfTurns: $numberOfTurns, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $ArenaFightCopyWith<$Res>  {
  factory $ArenaFightCopyWith(ArenaFight value, $Res Function(ArenaFight) _then) = _$ArenaFightCopyWithImpl;
@useResult
$Res call({
 String id, String opponentId, bool isVictory, int numberOfTurns, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$ArenaFightCopyWithImpl<$Res>
    implements $ArenaFightCopyWith<$Res> {
  _$ArenaFightCopyWithImpl(this._self, this._then);

  final ArenaFight _self;
  final $Res Function(ArenaFight) _then;

/// Create a copy of ArenaFight
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? opponentId = null,Object? isVictory = null,Object? numberOfTurns = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,opponentId: null == opponentId ? _self.opponentId : opponentId // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfTurns: null == numberOfTurns ? _self.numberOfTurns : numberOfTurns // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ArenaFight].
extension ArenaFightPatterns on ArenaFight {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArenaFight value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArenaFight() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArenaFight value)  $default,){
final _that = this;
switch (_that) {
case _ArenaFight():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArenaFight value)?  $default,){
final _that = this;
switch (_that) {
case _ArenaFight() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String opponentId,  bool isVictory,  int numberOfTurns,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArenaFight() when $default != null:
return $default(_that.id,_that.opponentId,_that.isVictory,_that.numberOfTurns,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String opponentId,  bool isVictory,  int numberOfTurns,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _ArenaFight():
return $default(_that.id,_that.opponentId,_that.isVictory,_that.numberOfTurns,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String opponentId,  bool isVictory,  int numberOfTurns,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _ArenaFight() when $default != null:
return $default(_that.id,_that.opponentId,_that.isVictory,_that.numberOfTurns,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _ArenaFight extends ArenaFight {
   _ArenaFight({required this.id, required this.opponentId, required this.isVictory, required this.numberOfTurns, this.isDeleted = false, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String opponentId;
@override final  bool isVictory;
@override final  int numberOfTurns;
@override@JsonKey() final  bool isDeleted;

/// Create a copy of ArenaFight
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArenaFightCopyWith<_ArenaFight> get copyWith => __$ArenaFightCopyWithImpl<_ArenaFight>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArenaFight&&(identical(other.id, id) || other.id == id)&&(identical(other.opponentId, opponentId) || other.opponentId == opponentId)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfTurns, numberOfTurns) || other.numberOfTurns == numberOfTurns)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,opponentId,isVictory,numberOfTurns,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'ArenaFight(id: $id, opponentId: $opponentId, isVictory: $isVictory, numberOfTurns: $numberOfTurns, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$ArenaFightCopyWith<$Res> implements $ArenaFightCopyWith<$Res> {
  factory _$ArenaFightCopyWith(_ArenaFight value, $Res Function(_ArenaFight) _then) = __$ArenaFightCopyWithImpl;
@override @useResult
$Res call({
 String id, String opponentId, bool isVictory, int numberOfTurns, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$ArenaFightCopyWithImpl<$Res>
    implements _$ArenaFightCopyWith<$Res> {
  __$ArenaFightCopyWithImpl(this._self, this._then);

  final _ArenaFight _self;
  final $Res Function(_ArenaFight) _then;

/// Create a copy of ArenaFight
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? opponentId = null,Object? isVictory = null,Object? numberOfTurns = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_ArenaFight(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,opponentId: null == opponentId ? _self.opponentId : opponentId // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfTurns: null == numberOfTurns ? _self.numberOfTurns : numberOfTurns // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
