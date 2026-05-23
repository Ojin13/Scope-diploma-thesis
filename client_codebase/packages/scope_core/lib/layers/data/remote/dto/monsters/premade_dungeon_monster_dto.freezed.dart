// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_dungeon_monster_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeDungeonMonsterDto {

 String get id; String get premadeDungeonEncounterId; String get premadeMonsterId; int get level; int get position; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; double get powerScalar; bool get isBoss;
/// Create a copy of PremadeDungeonMonsterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeDungeonMonsterDtoCopyWith<PremadeDungeonMonsterDto> get copyWith => _$PremadeDungeonMonsterDtoCopyWithImpl<PremadeDungeonMonsterDto>(this as PremadeDungeonMonsterDto, _$identity);

  /// Serializes this PremadeDungeonMonsterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeDungeonMonsterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeDungeonEncounterId, premadeDungeonEncounterId) || other.premadeDungeonEncounterId == premadeDungeonEncounterId)&&(identical(other.premadeMonsterId, premadeMonsterId) || other.premadeMonsterId == premadeMonsterId)&&(identical(other.level, level) || other.level == level)&&(identical(other.position, position) || other.position == position)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.powerScalar, powerScalar) || other.powerScalar == powerScalar)&&(identical(other.isBoss, isBoss) || other.isBoss == isBoss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeDungeonEncounterId,premadeMonsterId,level,position,createdAt,updatedAt,isDeleted,powerScalar,isBoss);

@override
String toString() {
  return 'PremadeDungeonMonsterDto(id: $id, premadeDungeonEncounterId: $premadeDungeonEncounterId, premadeMonsterId: $premadeMonsterId, level: $level, position: $position, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, powerScalar: $powerScalar, isBoss: $isBoss)';
}


}

/// @nodoc
abstract mixin class $PremadeDungeonMonsterDtoCopyWith<$Res>  {
  factory $PremadeDungeonMonsterDtoCopyWith(PremadeDungeonMonsterDto value, $Res Function(PremadeDungeonMonsterDto) _then) = _$PremadeDungeonMonsterDtoCopyWithImpl;
@useResult
$Res call({
 String id, String premadeDungeonEncounterId, String premadeMonsterId, int level, int position, DateTime createdAt, DateTime updatedAt, bool isDeleted, double powerScalar, bool isBoss
});




}
/// @nodoc
class _$PremadeDungeonMonsterDtoCopyWithImpl<$Res>
    implements $PremadeDungeonMonsterDtoCopyWith<$Res> {
  _$PremadeDungeonMonsterDtoCopyWithImpl(this._self, this._then);

  final PremadeDungeonMonsterDto _self;
  final $Res Function(PremadeDungeonMonsterDto) _then;

/// Create a copy of PremadeDungeonMonsterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeDungeonEncounterId = null,Object? premadeMonsterId = null,Object? level = null,Object? position = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? powerScalar = null,Object? isBoss = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeDungeonEncounterId: null == premadeDungeonEncounterId ? _self.premadeDungeonEncounterId : premadeDungeonEncounterId // ignore: cast_nullable_to_non_nullable
as String,premadeMonsterId: null == premadeMonsterId ? _self.premadeMonsterId : premadeMonsterId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,powerScalar: null == powerScalar ? _self.powerScalar : powerScalar // ignore: cast_nullable_to_non_nullable
as double,isBoss: null == isBoss ? _self.isBoss : isBoss // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeDungeonMonsterDto].
extension PremadeDungeonMonsterDtoPatterns on PremadeDungeonMonsterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeDungeonMonsterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeDungeonMonsterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeDungeonMonsterDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonMonsterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeDungeonMonsterDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonMonsterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeDungeonEncounterId,  String premadeMonsterId,  int level,  int position,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  double powerScalar,  bool isBoss)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeDungeonMonsterDto() when $default != null:
return $default(_that.id,_that.premadeDungeonEncounterId,_that.premadeMonsterId,_that.level,_that.position,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.powerScalar,_that.isBoss);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeDungeonEncounterId,  String premadeMonsterId,  int level,  int position,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  double powerScalar,  bool isBoss)  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonMonsterDto():
return $default(_that.id,_that.premadeDungeonEncounterId,_that.premadeMonsterId,_that.level,_that.position,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.powerScalar,_that.isBoss);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeDungeonEncounterId,  String premadeMonsterId,  int level,  int position,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  double powerScalar,  bool isBoss)?  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonMonsterDto() when $default != null:
return $default(_that.id,_that.premadeDungeonEncounterId,_that.premadeMonsterId,_that.level,_that.position,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.powerScalar,_that.isBoss);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeDungeonMonsterDto implements PremadeDungeonMonsterDto {
  const _PremadeDungeonMonsterDto({required this.id, required this.premadeDungeonEncounterId, required this.premadeMonsterId, required this.level, required this.position, required this.createdAt, required this.updatedAt, required this.isDeleted, this.powerScalar = 1.0, this.isBoss = false});
  factory _PremadeDungeonMonsterDto.fromJson(Map<String, dynamic> json) => _$PremadeDungeonMonsterDtoFromJson(json);

@override final  String id;
@override final  String premadeDungeonEncounterId;
@override final  String premadeMonsterId;
@override final  int level;
@override final  int position;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override@JsonKey() final  double powerScalar;
@override@JsonKey() final  bool isBoss;

/// Create a copy of PremadeDungeonMonsterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeDungeonMonsterDtoCopyWith<_PremadeDungeonMonsterDto> get copyWith => __$PremadeDungeonMonsterDtoCopyWithImpl<_PremadeDungeonMonsterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeDungeonMonsterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeDungeonMonsterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeDungeonEncounterId, premadeDungeonEncounterId) || other.premadeDungeonEncounterId == premadeDungeonEncounterId)&&(identical(other.premadeMonsterId, premadeMonsterId) || other.premadeMonsterId == premadeMonsterId)&&(identical(other.level, level) || other.level == level)&&(identical(other.position, position) || other.position == position)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.powerScalar, powerScalar) || other.powerScalar == powerScalar)&&(identical(other.isBoss, isBoss) || other.isBoss == isBoss));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeDungeonEncounterId,premadeMonsterId,level,position,createdAt,updatedAt,isDeleted,powerScalar,isBoss);

@override
String toString() {
  return 'PremadeDungeonMonsterDto(id: $id, premadeDungeonEncounterId: $premadeDungeonEncounterId, premadeMonsterId: $premadeMonsterId, level: $level, position: $position, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, powerScalar: $powerScalar, isBoss: $isBoss)';
}


}

/// @nodoc
abstract mixin class _$PremadeDungeonMonsterDtoCopyWith<$Res> implements $PremadeDungeonMonsterDtoCopyWith<$Res> {
  factory _$PremadeDungeonMonsterDtoCopyWith(_PremadeDungeonMonsterDto value, $Res Function(_PremadeDungeonMonsterDto) _then) = __$PremadeDungeonMonsterDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeDungeonEncounterId, String premadeMonsterId, int level, int position, DateTime createdAt, DateTime updatedAt, bool isDeleted, double powerScalar, bool isBoss
});




}
/// @nodoc
class __$PremadeDungeonMonsterDtoCopyWithImpl<$Res>
    implements _$PremadeDungeonMonsterDtoCopyWith<$Res> {
  __$PremadeDungeonMonsterDtoCopyWithImpl(this._self, this._then);

  final _PremadeDungeonMonsterDto _self;
  final $Res Function(_PremadeDungeonMonsterDto) _then;

/// Create a copy of PremadeDungeonMonsterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeDungeonEncounterId = null,Object? premadeMonsterId = null,Object? level = null,Object? position = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? powerScalar = null,Object? isBoss = null,}) {
  return _then(_PremadeDungeonMonsterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeDungeonEncounterId: null == premadeDungeonEncounterId ? _self.premadeDungeonEncounterId : premadeDungeonEncounterId // ignore: cast_nullable_to_non_nullable
as String,premadeMonsterId: null == premadeMonsterId ? _self.premadeMonsterId : premadeMonsterId // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,powerScalar: null == powerScalar ? _self.powerScalar : powerScalar // ignore: cast_nullable_to_non_nullable
as double,isBoss: null == isBoss ? _self.isBoss : isBoss // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
