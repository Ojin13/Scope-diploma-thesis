// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_dungeon_encounter_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeDungeonEncounterDto {

 String get id; String get premadeDungeonId; int get sortOrder; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted;
/// Create a copy of PremadeDungeonEncounterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeDungeonEncounterDtoCopyWith<PremadeDungeonEncounterDto> get copyWith => _$PremadeDungeonEncounterDtoCopyWithImpl<PremadeDungeonEncounterDto>(this as PremadeDungeonEncounterDto, _$identity);

  /// Serializes this PremadeDungeonEncounterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeDungeonEncounterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeDungeonId,sortOrder,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'PremadeDungeonEncounterDto(id: $id, premadeDungeonId: $premadeDungeonId, sortOrder: $sortOrder, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class $PremadeDungeonEncounterDtoCopyWith<$Res>  {
  factory $PremadeDungeonEncounterDtoCopyWith(PremadeDungeonEncounterDto value, $Res Function(PremadeDungeonEncounterDto) _then) = _$PremadeDungeonEncounterDtoCopyWithImpl;
@useResult
$Res call({
 String id, String premadeDungeonId, int sortOrder, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class _$PremadeDungeonEncounterDtoCopyWithImpl<$Res>
    implements $PremadeDungeonEncounterDtoCopyWith<$Res> {
  _$PremadeDungeonEncounterDtoCopyWithImpl(this._self, this._then);

  final PremadeDungeonEncounterDto _self;
  final $Res Function(PremadeDungeonEncounterDto) _then;

/// Create a copy of PremadeDungeonEncounterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? premadeDungeonId = null,Object? sortOrder = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeDungeonId: null == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeDungeonEncounterDto].
extension PremadeDungeonEncounterDtoPatterns on PremadeDungeonEncounterDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeDungeonEncounterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeDungeonEncounterDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeDungeonEncounterDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonEncounterDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeDungeonEncounterDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonEncounterDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String premadeDungeonId,  int sortOrder,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeDungeonEncounterDto() when $default != null:
return $default(_that.id,_that.premadeDungeonId,_that.sortOrder,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String premadeDungeonId,  int sortOrder,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonEncounterDto():
return $default(_that.id,_that.premadeDungeonId,_that.sortOrder,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String premadeDungeonId,  int sortOrder,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted)?  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonEncounterDto() when $default != null:
return $default(_that.id,_that.premadeDungeonId,_that.sortOrder,_that.createdAt,_that.updatedAt,_that.isDeleted);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeDungeonEncounterDto implements PremadeDungeonEncounterDto {
  const _PremadeDungeonEncounterDto({required this.id, required this.premadeDungeonId, required this.sortOrder, required this.createdAt, required this.updatedAt, required this.isDeleted});
  factory _PremadeDungeonEncounterDto.fromJson(Map<String, dynamic> json) => _$PremadeDungeonEncounterDtoFromJson(json);

@override final  String id;
@override final  String premadeDungeonId;
@override final  int sortOrder;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;

/// Create a copy of PremadeDungeonEncounterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeDungeonEncounterDtoCopyWith<_PremadeDungeonEncounterDto> get copyWith => __$PremadeDungeonEncounterDtoCopyWithImpl<_PremadeDungeonEncounterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeDungeonEncounterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeDungeonEncounterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.premadeDungeonId, premadeDungeonId) || other.premadeDungeonId == premadeDungeonId)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,premadeDungeonId,sortOrder,createdAt,updatedAt,isDeleted);

@override
String toString() {
  return 'PremadeDungeonEncounterDto(id: $id, premadeDungeonId: $premadeDungeonId, sortOrder: $sortOrder, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted)';
}


}

/// @nodoc
abstract mixin class _$PremadeDungeonEncounterDtoCopyWith<$Res> implements $PremadeDungeonEncounterDtoCopyWith<$Res> {
  factory _$PremadeDungeonEncounterDtoCopyWith(_PremadeDungeonEncounterDto value, $Res Function(_PremadeDungeonEncounterDto) _then) = __$PremadeDungeonEncounterDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String premadeDungeonId, int sortOrder, DateTime createdAt, DateTime updatedAt, bool isDeleted
});




}
/// @nodoc
class __$PremadeDungeonEncounterDtoCopyWithImpl<$Res>
    implements _$PremadeDungeonEncounterDtoCopyWith<$Res> {
  __$PremadeDungeonEncounterDtoCopyWithImpl(this._self, this._then);

  final _PremadeDungeonEncounterDto _self;
  final $Res Function(_PremadeDungeonEncounterDto) _then;

/// Create a copy of PremadeDungeonEncounterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? premadeDungeonId = null,Object? sortOrder = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,}) {
  return _then(_PremadeDungeonEncounterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,premadeDungeonId: null == premadeDungeonId ? _self.premadeDungeonId : premadeDungeonId // ignore: cast_nullable_to_non_nullable
as String,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
