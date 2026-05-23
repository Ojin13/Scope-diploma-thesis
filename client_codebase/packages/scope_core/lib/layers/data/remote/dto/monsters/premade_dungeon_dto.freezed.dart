// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'premade_dungeon_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PremadeDungeonDto {

 String get id; String get name; String get description; DateTime get createdAt; DateTime get updatedAt; bool get isDeleted; int get backgroundImageIndex;
/// Create a copy of PremadeDungeonDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PremadeDungeonDtoCopyWith<PremadeDungeonDto> get copyWith => _$PremadeDungeonDtoCopyWithImpl<PremadeDungeonDto>(this as PremadeDungeonDto, _$identity);

  /// Serializes this PremadeDungeonDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PremadeDungeonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.backgroundImageIndex, backgroundImageIndex) || other.backgroundImageIndex == backgroundImageIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,createdAt,updatedAt,isDeleted,backgroundImageIndex);

@override
String toString() {
  return 'PremadeDungeonDto(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, backgroundImageIndex: $backgroundImageIndex)';
}


}

/// @nodoc
abstract mixin class $PremadeDungeonDtoCopyWith<$Res>  {
  factory $PremadeDungeonDtoCopyWith(PremadeDungeonDto value, $Res Function(PremadeDungeonDto) _then) = _$PremadeDungeonDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, DateTime createdAt, DateTime updatedAt, bool isDeleted, int backgroundImageIndex
});




}
/// @nodoc
class _$PremadeDungeonDtoCopyWithImpl<$Res>
    implements $PremadeDungeonDtoCopyWith<$Res> {
  _$PremadeDungeonDtoCopyWithImpl(this._self, this._then);

  final PremadeDungeonDto _self;
  final $Res Function(PremadeDungeonDto) _then;

/// Create a copy of PremadeDungeonDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? backgroundImageIndex = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,backgroundImageIndex: null == backgroundImageIndex ? _self.backgroundImageIndex : backgroundImageIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PremadeDungeonDto].
extension PremadeDungeonDtoPatterns on PremadeDungeonDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PremadeDungeonDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PremadeDungeonDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PremadeDungeonDto value)  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PremadeDungeonDto value)?  $default,){
final _that = this;
switch (_that) {
case _PremadeDungeonDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  int backgroundImageIndex)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PremadeDungeonDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.backgroundImageIndex);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  int backgroundImageIndex)  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonDto():
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.backgroundImageIndex);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  DateTime createdAt,  DateTime updatedAt,  bool isDeleted,  int backgroundImageIndex)?  $default,) {final _that = this;
switch (_that) {
case _PremadeDungeonDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.isDeleted,_that.backgroundImageIndex);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PremadeDungeonDto implements PremadeDungeonDto {
  const _PremadeDungeonDto({required this.id, required this.name, required this.description, required this.createdAt, required this.updatedAt, required this.isDeleted, this.backgroundImageIndex = 0});
  factory _PremadeDungeonDto.fromJson(Map<String, dynamic> json) => _$PremadeDungeonDtoFromJson(json);

@override final  String id;
@override final  String name;
@override final  String description;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  bool isDeleted;
@override@JsonKey() final  int backgroundImageIndex;

/// Create a copy of PremadeDungeonDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PremadeDungeonDtoCopyWith<_PremadeDungeonDto> get copyWith => __$PremadeDungeonDtoCopyWithImpl<_PremadeDungeonDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PremadeDungeonDtoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PremadeDungeonDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isDeleted, isDeleted) || other.isDeleted == isDeleted)&&(identical(other.backgroundImageIndex, backgroundImageIndex) || other.backgroundImageIndex == backgroundImageIndex));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,description,createdAt,updatedAt,isDeleted,backgroundImageIndex);

@override
String toString() {
  return 'PremadeDungeonDto(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, isDeleted: $isDeleted, backgroundImageIndex: $backgroundImageIndex)';
}


}

/// @nodoc
abstract mixin class _$PremadeDungeonDtoCopyWith<$Res> implements $PremadeDungeonDtoCopyWith<$Res> {
  factory _$PremadeDungeonDtoCopyWith(_PremadeDungeonDto value, $Res Function(_PremadeDungeonDto) _then) = __$PremadeDungeonDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, DateTime createdAt, DateTime updatedAt, bool isDeleted, int backgroundImageIndex
});




}
/// @nodoc
class __$PremadeDungeonDtoCopyWithImpl<$Res>
    implements _$PremadeDungeonDtoCopyWith<$Res> {
  __$PremadeDungeonDtoCopyWithImpl(this._self, this._then);

  final _PremadeDungeonDto _self;
  final $Res Function(_PremadeDungeonDto) _then;

/// Create a copy of PremadeDungeonDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? createdAt = null,Object? updatedAt = null,Object? isDeleted = null,Object? backgroundImageIndex = null,}) {
  return _then(_PremadeDungeonDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,isDeleted: null == isDeleted ? _self.isDeleted : isDeleted // ignore: cast_nullable_to_non_nullable
as bool,backgroundImageIndex: null == backgroundImageIndex ? _self.backgroundImageIndex : backgroundImageIndex // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
