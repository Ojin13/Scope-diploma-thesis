// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dungeon_fight_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DungeonFightDto {

 String get id; String get dungeonId; bool get isVictory; int get numberOfAttempts; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of DungeonFightDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DungeonFightDtoCopyWith<DungeonFightDto> get copyWith => _$DungeonFightDtoCopyWithImpl<DungeonFightDto>(this as DungeonFightDto, _$identity);

  /// Serializes this DungeonFightDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DungeonFightDto&&(identical(other.id, id) || other.id == id)&&(identical(other.dungeonId, dungeonId) || other.dungeonId == dungeonId)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfAttempts, numberOfAttempts) || other.numberOfAttempts == numberOfAttempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,dungeonId,isVictory,numberOfAttempts,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'DungeonFightDto(id: $id, dungeonId: $dungeonId, isVictory: $isVictory, numberOfAttempts: $numberOfAttempts, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $DungeonFightDtoCopyWith<$Res>  {
  factory $DungeonFightDtoCopyWith(DungeonFightDto value, $Res Function(DungeonFightDto) _then) = _$DungeonFightDtoCopyWithImpl;
@useResult
$Res call({
 String id, String dungeonId, bool isVictory, int numberOfAttempts, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$DungeonFightDtoCopyWithImpl<$Res>
    implements $DungeonFightDtoCopyWith<$Res> {
  _$DungeonFightDtoCopyWithImpl(this._self, this._then);

  final DungeonFightDto _self;
  final $Res Function(DungeonFightDto) _then;

/// Create a copy of DungeonFightDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dungeonId = null,Object? isVictory = null,Object? numberOfAttempts = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dungeonId: null == dungeonId ? _self.dungeonId : dungeonId // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfAttempts: null == numberOfAttempts ? _self.numberOfAttempts : numberOfAttempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DungeonFightDto].
extension DungeonFightDtoPatterns on DungeonFightDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DungeonFightDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DungeonFightDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DungeonFightDto value)  $default,){
final _that = this;
switch (_that) {
case _DungeonFightDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DungeonFightDto value)?  $default,){
final _that = this;
switch (_that) {
case _DungeonFightDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String dungeonId,  bool isVictory,  int numberOfAttempts,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DungeonFightDto() when $default != null:
return $default(_that.id,_that.dungeonId,_that.isVictory,_that.numberOfAttempts,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String dungeonId,  bool isVictory,  int numberOfAttempts,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _DungeonFightDto():
return $default(_that.id,_that.dungeonId,_that.isVictory,_that.numberOfAttempts,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String dungeonId,  bool isVictory,  int numberOfAttempts,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _DungeonFightDto() when $default != null:
return $default(_that.id,_that.dungeonId,_that.isVictory,_that.numberOfAttempts,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DungeonFightDto implements DungeonFightDto {
  const _DungeonFightDto({required this.id, required this.dungeonId, required this.isVictory, required this.numberOfAttempts, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _DungeonFightDto.fromJson(Map<String, dynamic> json) => _$DungeonFightDtoFromJson(json);

@override final  String id;
@override final  String dungeonId;
@override final  bool isVictory;
@override final  int numberOfAttempts;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of DungeonFightDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DungeonFightDtoCopyWith<_DungeonFightDto> get copyWith => __$DungeonFightDtoCopyWithImpl<_DungeonFightDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DungeonFightDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DungeonFightDto&&(identical(other.id, id) || other.id == id)&&(identical(other.dungeonId, dungeonId) || other.dungeonId == dungeonId)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfAttempts, numberOfAttempts) || other.numberOfAttempts == numberOfAttempts)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,dungeonId,isVictory,numberOfAttempts,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'DungeonFightDto(id: $id, dungeonId: $dungeonId, isVictory: $isVictory, numberOfAttempts: $numberOfAttempts, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$DungeonFightDtoCopyWith<$Res> implements $DungeonFightDtoCopyWith<$Res> {
  factory _$DungeonFightDtoCopyWith(_DungeonFightDto value, $Res Function(_DungeonFightDto) _then) = __$DungeonFightDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String dungeonId, bool isVictory, int numberOfAttempts, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$DungeonFightDtoCopyWithImpl<$Res>
    implements _$DungeonFightDtoCopyWith<$Res> {
  __$DungeonFightDtoCopyWithImpl(this._self, this._then);

  final _DungeonFightDto _self;
  final $Res Function(_DungeonFightDto) _then;

/// Create a copy of DungeonFightDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dungeonId = null,Object? isVictory = null,Object? numberOfAttempts = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_DungeonFightDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dungeonId: null == dungeonId ? _self.dungeonId : dungeonId // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfAttempts: null == numberOfAttempts ? _self.numberOfAttempts : numberOfAttempts // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
