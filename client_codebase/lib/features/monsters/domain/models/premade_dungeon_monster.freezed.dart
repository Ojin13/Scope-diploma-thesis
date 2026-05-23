// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_dungeon_monster.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PremadeDungeonMonster {

 DateTime get createdAt; DateTime get updatedAtUtc; String get id; String get premadeDungeonEncounterId; String get premadeMonsterId; int get level; int get position; double get powerScalar; bool get isBoss; bool get isDeleted;
/// Create a copy of PremadeDungeonMonster
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeDungeonMonsterCopyWith<PremadeDungeonMonster> get copyWith => _$PremadeDungeonMonsterCopyWithImpl<PremadeDungeonMonster>(this as PremadeDungeonMonster, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeDungeonMonster&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc)&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeDungeonEncounterId, premadeDungeonEncounterId) || other.premadeDungeonEncounterId == premadeDungeonEncounterId)&&(identical(other.premadeMonsterId, premadeMonsterId) || other.premadeMonsterId == premadeMonsterId)&&(identical(other.level, level) || other.level == level)&&(identical(other.position, position) || other.position == position)&&(identical(other.powerScalar, powerScalar) || other.powerScalar == powerScalar)&&(identical(other.isBoss, isBoss) || other.isBoss == isBoss)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}


@override
int get hashCode => Object.hash(runtimeType,createdAt,updatedAtUtc,id,premadeDungeonEncounterId,premadeMonsterId,level,position,powerScalar,isBoss,isDeleted);

@override
String toString() {
  return 'PremadeDungeonMonster(createdAt: $createdAt, updatedAtUtc: $updatedAtUtc, id: $id, premadeDungeonEncounterId: $premadeDungeonEncounterId, premadeMonsterId: $premadeMonsterId, level: $level, position: $position, powerScalar: $powerScalar, isBoss: $isBoss, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $PremadeDungeonMonsterCopyWith<$Res>  {
  factory $PremadeDungeonMonsterCopyWith(PremadeDungeonMonster value, $Res Function(PremadeDungeonMonster) _then) = _$PremadeDungeonMonsterCopyWithImpl;
@useResult
$Res call({
 String id, String premadeDungeonEncounterId, String premadeMonsterId, int level, int position, double powerScalar, bool isBoss, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class _$PremadeDungeonMonsterCopyWithImpl<$Res>
    implements $PremadeDungeonMonsterCopyWith<$Res> {
  _$PremadeDungeonMonsterCopyWithImpl(this._self, this._then);

  final PremadeDungeonMonster _self;
  final $Res Function(PremadeDungeonMonster) _then;

/// Create a copy of PremadeDungeonMonster
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeDungeonEncounterId = null,Object? premadeMonsterId = null,Object? level = null,Object? position = null,Object? powerScalar = null,Object? isBoss = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeDungeonEncounterId: null == premadeDungeonEncounterId ? _self.premadeDungeonEncounterId : premadeDungeonEncounterId // ignore: cast_nullable_to_non_nullable
as String,premadeMonsterId: null == premadeMonsterId ? _self.premadeMonsterId : premadeMonsterId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,powerScalar: null == powerScalar ? _self.powerScalar : powerScalar // ignore: cast_nullable_to_non_nullable
as double,isBoss: null == isBoss ? _self.isBoss : isBoss // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt! : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc! : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeDungeonMonster].
extension PremadeDungeonMonsterPatterns on PremadeDungeonMonster {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeDungeonMonster value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeDungeonMonster() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeDungeonMonster value)  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonMonster():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeDungeonMonster value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonMonster() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeDungeonEncounterId,  String premadeMonsterId,  int level,  int position,  double powerScalar,  bool isBoss,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeDungeonMonster() when $default != null:
return $default(_that.id,_that.premadeDungeonEncounterId,_that.premadeMonsterId,_that.level,_that.position,_that.powerScalar,_that.isBoss,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeDungeonEncounterId,  String premadeMonsterId,  int level,  int position,  double powerScalar,  bool isBoss,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonMonster():
return $default(_that.id,_that.premadeDungeonEncounterId,_that.premadeMonsterId,_that.level,_that.position,_that.powerScalar,_that.isBoss,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeDungeonEncounterId,  String premadeMonsterId,  int level,  int position,  double powerScalar,  bool isBoss,  bool isDeleted,  DateTime? createdAt,  DateTime? updatedAtUtc)?  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonMonster() when $default != null:
return $default(_that.id,_that.premadeDungeonEncounterId,_that.premadeMonsterId,_that.level,_that.position,_that.powerScalar,_that.isBoss,_that.isDeleted,_that.createdAt,_that.updatedAtUtc);case _:
  return null;

}
}

}

/// @nodoc


class _PremadeDungeonMonster extends PremadeDungeonMonster {
   _PremadeDungeonMonster({required this.id, required this.premadeDungeonEncounterId, required this.premadeMonsterId, required this.level, required this.position, this.powerScalar = 1.0, this.isBoss = false, this.isDeleted = false, final  DateTime? createdAt, final  DateTime? updatedAtUtc}): super._(createdAt: createdAt, updatedAtUtc: updatedAtUtc);
  

@override final  String id;
@override final  String premadeDungeonEncounterId;
@override final  String premadeMonsterId;
@override final  int level;
@override final  int position;
@override@JsonKey() final  double powerScalar;
@override@JsonKey() final  bool isBoss;
@override@JsonKey() final  bool isDeleted;

/// Create a copy of PremadeDungeonMonster
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeDungeonMonsterCopyWith<_PremadeDungeonMonster> get copyWith => __$PremadeDungeonMonsterCopyWithImpl<_PremadeDungeonMonster>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeDungeonMonster&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeDungeonEncounterId, premadeDungeonEncounterId) || other.premadeDungeonEncounterId == premadeDungeonEncounterId)&&(identical(other.premadeMonsterId, premadeMonsterId) || other.premadeMonsterId == premadeMonsterId)&&(identical(other.level, level) || other.level == level)&&(identical(other.position, position) || other.position == position)&&(identical(other.powerScalar, powerScalar) || other.powerScalar == powerScalar)&&(identical(other.isBoss, isBoss) || other.isBoss == isBoss)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAtUtc, updatedAtUtc) || other.updatedAtUtc == updatedAtUtc));
}


@override
int get hashCode => Object.hash(runtimeType,id,premadeDungeonEncounterId,premadeMonsterId,level,position,powerScalar,isBoss,isDeleted,createdAt,updatedAtUtc);

@override
String toString() {
  return 'PremadeDungeonMonster(id: $id, premadeDungeonEncounterId: $premadeDungeonEncounterId, premadeMonsterId: $premadeMonsterId, level: $level, position: $position, powerScalar: $powerScalar, isBoss: $isBoss, isDeleted: $isDeleted, createdAt: $createdAt, updatedAtUtc: $updatedAtUtc)';
}


}

/// @nodoc
abstract mixin class _$PremadeDungeonMonsterCopyWith<$Res> implements $PremadeDungeonMonsterCopyWith<$Res> {
  factory _$PremadeDungeonMonsterCopyWith(_PremadeDungeonMonster value, $Res Function(_PremadeDungeonMonster) _then) = __$PremadeDungeonMonsterCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeDungeonEncounterId, String premadeMonsterId, int level, int position, double powerScalar, bool isBoss, bool isDeleted, DateTime? createdAt, DateTime? updatedAtUtc
});




}
/// @nodoc
class __$PremadeDungeonMonsterCopyWithImpl<$Res>
    implements _$PremadeDungeonMonsterCopyWith<$Res> {
  __$PremadeDungeonMonsterCopyWithImpl(this._self, this._then);

  final _PremadeDungeonMonster _self;
  final $Res Function(_PremadeDungeonMonster) _then;

/// Create a copy of PremadeDungeonMonster
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeDungeonEncounterId = null,Object? premadeMonsterId = null,Object? level = null,Object? position = null,Object? powerScalar = null,Object? isBoss = null,Object? isDeleted = null,Object? createdAt = freezed,Object? updatedAtUtc = freezed,}) {
  return _then(_PremadeDungeonMonster(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeDungeonEncounterId: null == premadeDungeonEncounterId ? _self.premadeDungeonEncounterId : premadeDungeonEncounterId // ignore: cast_nullable_to_non_nullable
as String,premadeMonsterId: null == premadeMonsterId ? _self.premadeMonsterId : premadeMonsterId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,powerScalar: null == powerScalar ? _self.powerScalar : powerScalar // ignore: cast_nullable_to_non_nullable
as double,isBoss: null == isBoss ? _self.isBoss : isBoss // ignore: cast_nullable_to_non_nullable
as bool,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAtUtc: freezed == updatedAtUtc ? _self.updatedAtUtc : updatedAtUtc // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
