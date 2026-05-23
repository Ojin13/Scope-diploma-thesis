// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'arena_fight_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ArenaFightDto {

 String get id; String get opponentId; bool get isVictory; int get numberOfTurns; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of ArenaFightDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ArenaFightDtoCopyWith<ArenaFightDto> get copyWith => _$ArenaFightDtoCopyWithImpl<ArenaFightDto>(this as ArenaFightDto, _$identity);

  /// Serializes this ArenaFightDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ArenaFightDto&&(identical(other.id, id) || other.id == id)&&(identical(other.opponentId, opponentId) || other.opponentId == opponentId)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfTurns, numberOfTurns) || other.numberOfTurns == numberOfTurns)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,opponentId,isVictory,numberOfTurns,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'ArenaFightDto(id: $id, opponentId: $opponentId, isVictory: $isVictory, numberOfTurns: $numberOfTurns, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $ArenaFightDtoCopyWith<$Res>  {
  factory $ArenaFightDtoCopyWith(ArenaFightDto value, $Res Function(ArenaFightDto) _then) = _$ArenaFightDtoCopyWithImpl;
@useResult
$Res call({
 String id, String opponentId, bool isVictory, int numberOfTurns, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$ArenaFightDtoCopyWithImpl<$Res>
    implements $ArenaFightDtoCopyWith<$Res> {
  _$ArenaFightDtoCopyWithImpl(this._self, this._then);

  final ArenaFightDto _self;
  final $Res Function(ArenaFightDto) _then;

/// Create a copy of ArenaFightDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? opponentId = null,Object? isVictory = null,Object? numberOfTurns = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,opponentId: null == opponentId ? _self.opponentId : opponentId // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfTurns: null == numberOfTurns ? _self.numberOfTurns : numberOfTurns // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [ArenaFightDto].
extension ArenaFightDtoPatterns on ArenaFightDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ArenaFightDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ArenaFightDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ArenaFightDto value)  $default,){
final _that = this;
switch (_that) {
case _ArenaFightDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ArenaFightDto value)?  $default,){
final _that = this;
switch (_that) {
case _ArenaFightDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String opponentId,  bool isVictory,  int numberOfTurns,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ArenaFightDto() when $default != null:
return $default(_that.id,_that.opponentId,_that.isVictory,_that.numberOfTurns,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String opponentId,  bool isVictory,  int numberOfTurns,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _ArenaFightDto():
return $default(_that.id,_that.opponentId,_that.isVictory,_that.numberOfTurns,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String opponentId,  bool isVictory,  int numberOfTurns,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _ArenaFightDto() when $default != null:
return $default(_that.id,_that.opponentId,_that.isVictory,_that.numberOfTurns,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ArenaFightDto implements ArenaFightDto {
  const _ArenaFightDto({required this.id, required this.opponentId, required this.isVictory, required this.numberOfTurns, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _ArenaFightDto.fromJson(Map<String, dynamic> json) => _$ArenaFightDtoFromJson(json);

@override final  String id;
@override final  String opponentId;
@override final  bool isVictory;
@override final  int numberOfTurns;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of ArenaFightDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ArenaFightDtoCopyWith<_ArenaFightDto> get copyWith => __$ArenaFightDtoCopyWithImpl<_ArenaFightDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ArenaFightDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ArenaFightDto&&(identical(other.id, id) || other.id == id)&&(identical(other.opponentId, opponentId) || other.opponentId == opponentId)&&(identical(other.isVictory, isVictory) || other.isVictory == isVictory)&&(identical(other.numberOfTurns, numberOfTurns) || other.numberOfTurns == numberOfTurns)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,opponentId,isVictory,numberOfTurns,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'ArenaFightDto(id: $id, opponentId: $opponentId, isVictory: $isVictory, numberOfTurns: $numberOfTurns, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$ArenaFightDtoCopyWith<$Res> implements $ArenaFightDtoCopyWith<$Res> {
  factory _$ArenaFightDtoCopyWith(_ArenaFightDto value, $Res Function(_ArenaFightDto) _then) = __$ArenaFightDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String opponentId, bool isVictory, int numberOfTurns, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$ArenaFightDtoCopyWithImpl<$Res>
    implements _$ArenaFightDtoCopyWith<$Res> {
  __$ArenaFightDtoCopyWithImpl(this._self, this._then);

  final _ArenaFightDto _self;
  final $Res Function(_ArenaFightDto) _then;

/// Create a copy of ArenaFightDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? opponentId = null,Object? isVictory = null,Object? numberOfTurns = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_ArenaFightDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,opponentId: null == opponentId ? _self.opponentId : opponentId // ignore: cast_nullable_to_non_nullable
as String,isVictory: null == isVictory ? _self.isVictory : isVictory // ignore: cast_nullable_to_non_nullable
as bool,numberOfTurns: null == numberOfTurns ? _self.numberOfTurns : numberOfTurns // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
