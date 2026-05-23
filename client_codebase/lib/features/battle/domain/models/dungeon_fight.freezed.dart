// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dungeon_fight.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DungeonFight {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get dungeonId; bool get isVictory; int get numberOfAttempts; bool get isDeleted;
/// Create a copy of DungeonFight
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DungeonFightCopyWith<DungeonFight> get copyWith => _$DungeonFightCopyWithImpl<DungeonFight>(this as DungeonFight, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DungeonFight&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.dungeonId, dungeonId) || other.dungeonId == dungeonId)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfAttempts, numberOfAttempts) || other.numberOfAttempts == numberOfAttempts)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,dungeonId,isVictory,numberOfAttempts,isDeleted);

@override
String toString() {
  return 'DungeonFight(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, dungeonId: $dungeonId, isVictory: $isVictory, numberOfAttempts: $numberOfAttempts, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $DungeonFightCopyWith<$Res>  {
  factory $DungeonFightCopyWith(DungeonFight value, $Res Function(DungeonFight) _then) = _$DungeonFightCopyWithImpl;
@useResult
$Res call({
 String id, String dungeonId, bool isVictory, int numberOfAttempts, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$DungeonFightCopyWithImpl<$Res>
    implements $DungeonFightCopyWith<$Res> {
  _$DungeonFightCopyWithImpl(this._self, this._then);

  final DungeonFight _self;
  final $Res Function(DungeonFight) _then;

/// Create a copy of DungeonFight
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dungeonId = null,Object? isVictory = null,Object? numberOfAttempts = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dungeonId: null == dungeonId ? _self.dungeonId : dungeonId // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfAttempts: null == numberOfAttempts ? _self.numberOfAttempts : numberOfAttempts // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [DungeonFight].
extension DungeonFightPatterns on DungeonFight {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DungeonFight value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DungeonFight() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DungeonFight value)  $default,){
final _that = this;
switch (_that) {
case _DungeonFight():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DungeonFight value)?  $default,){
final _that = this;
switch (_that) {
case _DungeonFight() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String dungeonId,  bool isVictory,  int numberOfAttempts,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DungeonFight() when $default != null:
return $default(_that.id,_that.dungeonId,_that.isVictory,_that.numberOfAttempts,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String dungeonId,  bool isVictory,  int numberOfAttempts,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _DungeonFight():
return $default(_that.id,_that.dungeonId,_that.isVictory,_that.numberOfAttempts,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String dungeonId,  bool isVictory,  int numberOfAttempts,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _DungeonFight() when $default != null:
return $default(_that.id,_that.dungeonId,_that.isVictory,_that.numberOfAttempts,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _DungeonFight extends DungeonFight {
   _DungeonFight({required this.id, required this.dungeonId, required this.isVictory, this.numberOfAttempts = 0, this.isDeleted = false, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String dungeonId;
@override final  bool isVictory;
@override@JsonKey() final  int numberOfAttempts;
@override@JsonKey() final  bool isDeleted;

/// Create a copy of DungeonFight
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DungeonFightCopyWith<_DungeonFight> get copyWith => __$DungeonFightCopyWithImpl<_DungeonFight>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DungeonFight&&(identical(other.id, id) || other.id == id)&&(identical(other.dungeonId, dungeonId) || other.dungeonId == dungeonId)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfAttempts, numberOfAttempts) || other.numberOfAttempts == numberOfAttempts)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,dungeonId,isVictory,numberOfAttempts,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'DungeonFight(id: $id, dungeonId: $dungeonId, isVictory: $isVictory, numberOfAttempts: $numberOfAttempts, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$DungeonFightCopyWith<$Res> implements $DungeonFightCopyWith<$Res> {
  factory _$DungeonFightCopyWith(_DungeonFight value, $Res Function(_DungeonFight) _then) = __$DungeonFightCopyWithImpl;
@override @useResult
$Res call({
 String id, String dungeonId, bool isVictory, int numberOfAttempts, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$DungeonFightCopyWithImpl<$Res>
    implements _$DungeonFightCopyWith<$Res> {
  __$DungeonFightCopyWithImpl(this._self, this._then);

  final _DungeonFight _self;
  final $Res Function(_DungeonFight) _then;

/// Create a copy of DungeonFight
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dungeonId = null,Object? isVictory = null,Object? numberOfAttempts = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_DungeonFight(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dungeonId: null == dungeonId ? _self.dungeonId : dungeonId // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfAttempts: null == numberOfAttempts ? _self.numberOfAttempts : numberOfAttempts // ignore: cast_nullable_to_non_nullable
as int,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
